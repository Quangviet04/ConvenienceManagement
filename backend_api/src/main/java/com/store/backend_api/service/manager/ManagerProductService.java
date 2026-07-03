package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.CreateProductRequest;
import com.store.backend_api.dto.manager.ManagerProductResponse;
import com.store.backend_api.dto.manager.UpdateProductRequest;

import java.util.List;

public interface ManagerProductService {
    List<ManagerProductResponse> getAllProducts();
    ManagerProductResponse createProduct(
            CreateProductRequest request);
    ManagerProductResponse updateProduct(long productId, UpdateProductRequest request);
    ManagerProductResponse updateProductStatus(long productId, boolean isActive);
    List<ManagerProductResponse> searchProducts(String keyword);
    List<ManagerProductResponse> filterByStatus(boolean isActive);
    List<ManagerProductResponse> filterByCategory(Long categoryId);
}
