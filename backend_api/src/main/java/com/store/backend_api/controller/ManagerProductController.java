package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.CreateProductRequest;
import com.store.backend_api.dto.manager.ManagerProductResponse;
import com.store.backend_api.dto.manager.UpdateProductRequest;
import com.store.backend_api.service.manager.ManagerProductService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/manager/products")
@RequiredArgsConstructor
public class ManagerProductController {

    private final ManagerProductService managerProductService;

    @GetMapping
    public List<ManagerProductResponse> getProducts() {

        return managerProductService.getAllProducts();

    }
    @PostMapping
    public ManagerProductResponse createProduct(
            @Valid @RequestBody CreateProductRequest request
    ) {
        return managerProductService.createProduct(request);
    }
    @PutMapping("/{productId}")
    public ManagerProductResponse updateProduct(@PathVariable long productId,
                                                @Valid @RequestBody UpdateProductRequest request){
        return managerProductService.updateProduct(productId, request);
    }
    @PatchMapping("/{productId}/status")
    public ManagerProductResponse updateProductStatus(@PathVariable long productId,
                                                      @RequestBody Boolean  isActive){
        return managerProductService.updateProductStatus(productId, isActive);
    }
    @GetMapping("/search")
    public List<ManagerProductResponse> searchProducts(
            @RequestParam String keyword
    ){
        return managerProductService.searchProducts(keyword);
    }
    @GetMapping("/status")
    public List<ManagerProductResponse> filterByStatus(
            @RequestParam boolean active
    ) {
        return managerProductService.filterByStatus(active);
    }
    @GetMapping("/category")
    public List<ManagerProductResponse> filterByCategory(
            @RequestParam Long categoryId
    ){
        return managerProductService.filterByCategory(categoryId);
    }
}
