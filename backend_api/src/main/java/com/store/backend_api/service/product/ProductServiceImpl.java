package com.store.backend_api.service.product;

import com.store.backend_api.dto.product.ProductResponse;
import com.store.backend_api.entity.ProductEntity;
import com.store.backend_api.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProductServiceImpl implements ProductService {

    private final ProductRepository productRepository;

    @Override
    public List<ProductResponse> getAllProducts() {

        return productRepository.findAll()
                .stream()
                .map(this::toResponse)
                .toList();
    }

    @Override
    public ProductResponse getProductById(Long id) {

        ProductEntity product =
                productRepository.findById(id)
                        .orElseThrow(() ->
                                new RuntimeException("Product not found"));

        return toResponse(product);
    }

    @Override
    public List<ProductResponse> searchProducts(String keyword) {

        return productRepository
                .findByProductNameContainingIgnoreCase(keyword)
                .stream()
                .map(this::toResponse)
                .toList();
    }

    private ProductResponse toResponse(ProductEntity product) {

        return ProductResponse.builder()
                .productId(product.getProductId())
                .productName(product.getProductName())
                .barcode(product.getBarcode())
                .basePrice(product.getBasePrice())
                .imageUrl(product.getImageUrl())
                .build();
    }
}