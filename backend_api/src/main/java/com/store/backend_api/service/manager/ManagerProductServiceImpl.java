package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.CreateProductRequest;
import com.store.backend_api.dto.manager.ManagerProductResponse;
import com.store.backend_api.dto.manager.UpdateProductRequest;
import com.store.backend_api.entity.CategoryEntity;
import com.store.backend_api.entity.ProductEntity;
import com.store.backend_api.repository.CategoryRepository;
import com.store.backend_api.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ManagerProductServiceImpl implements ManagerProductService {
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    @Override
    public List<ManagerProductResponse> getAllProducts() {
        return productRepository.findAll()
                .stream()
                .map(p -> ManagerProductResponse.builder()
                        .productId(p.getProductId())
                        .productName(p.getProductName())
                        .barcode(p.getBarcode())
                        .basePrice(p.getBasePrice())
                        .category(p.getCategory().getCategoryName())
                        .isActive(p.getIsActive())
                        .build())
                .toList();
    }
    @Override
    public ManagerProductResponse createProduct(CreateProductRequest request) {

        CategoryEntity category = categoryRepository
                .findById(request.getCategoryId())
                .orElseThrow(() ->
                        new RuntimeException("Category not found"));

        ProductEntity product = ProductEntity.builder()
                .category(category)
                .productName(request.getProductName())
                .barcode(request.getBarcode())
                .basePrice(request.getBasePrice())
                .imageUrl(request.getImageUrl())
                .isActive(true)
                .build();

        product = productRepository.save(product);

        return ManagerProductResponse.builder()
                .productId(product.getProductId())
                .productName(product.getProductName())
                .barcode(product.getBarcode())
                .basePrice(product.getBasePrice())
                .category(category.getCategoryName())
                .isActive(product.getIsActive())
                .build();
    }
    @Override
    public  ManagerProductResponse updateProduct(long productId, UpdateProductRequest request){
            ProductEntity product = productRepository
                    .findById(productId)
                    .orElseThrow(() ->
                            new RuntimeException("Product not found"));
            CategoryEntity category =  categoryRepository
                    .findById(request.getCategoryId())
                    .orElseThrow(()->
                            new  RuntimeException("Category not found"));
            product.setCategory(category);
            product.setProductName(request.getProductName());
            product.setBarcode(request.getBarcode());
            product.setBasePrice(request.getBasePrice());
            product.setImageUrl(request.getImageUrl());

            product = productRepository.save(product);

            return  ManagerProductResponse.builder()
                    .productId(product.getProductId())
                    .productName(product.getProductName())
                    .barcode(product.getBarcode())
                    .basePrice(product.getBasePrice())
                    .category(category.getCategoryName())
                    .isActive(product.getIsActive())
                    .build();
    }
    @Override
    public  ManagerProductResponse updateProductStatus(long productId, boolean isActive){
        ProductEntity product = productRepository
                .findById(productId)
                .orElseThrow(()->
                        new RuntimeException("Product not found"));
        product.setIsActive(isActive);
        product = productRepository.save(product);
        return  ManagerProductResponse.builder()
                .productId(product.getProductId())
                .productName(product.getProductName())
                .barcode(product.getBarcode())
                .basePrice(product.getBasePrice())
                .isActive(product.getIsActive())
                .build();
    }
    @Override
    public List<ManagerProductResponse> searchProducts(String keyword) {

        return productRepository
                .findByProductNameContainingIgnoreCase(keyword)
                .stream()
                .map(product -> ManagerProductResponse.builder()
                        .productId(product.getProductId())
                        .productName(product.getProductName())
                        .barcode(product.getBarcode())
                        .basePrice(product.getBasePrice())
                        .category(product.getCategory().getCategoryName())
                        .isActive(product.getIsActive())
                        .build())
                .toList();
    }
    @Override
    public List<ManagerProductResponse> filterByStatus(boolean isActive) {

        return productRepository.findByIsActive(isActive)
                .stream()
                .map(product -> ManagerProductResponse.builder()
                        .productId(product.getProductId())
                        .categoryId(product.getCategory().getCategoryId())
                        .productName(product.getProductName())
                        .barcode(product.getBarcode())
                        .basePrice(product.getBasePrice())
                        .category(product.getCategory().getCategoryName())
                        .isActive(product.getIsActive())
                        .build())
                .toList();
    }
    @Override
    public List<ManagerProductResponse> filterByCategory(Long categoryId) {

        return productRepository.findByCategory_CategoryId(categoryId)
                .stream()
                .map(product -> ManagerProductResponse.builder()
                        .productId(product.getProductId())
                        .categoryId(product.getCategory().getCategoryId())
                        .productName(product.getProductName())
                        .barcode(product.getBarcode())
                        .basePrice(product.getBasePrice())
                        .category(product.getCategory().getCategoryName())
                        .isActive(product.getIsActive())
                        .build())
                .toList();
    }
}
