package com.store.backend_api.service.feedback;

import com.store.backend_api.dto.feedback.CreateFeedbackRequest;
import com.store.backend_api.dto.feedback.FeedbackResponse;
import com.store.backend_api.entity.FeedbackEntity;
import com.store.backend_api.entity.OrderEntity;
import com.store.backend_api.repository.FeedbackRepository;
import com.store.backend_api.repository.OrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class FeedbackServiceImpl
        implements FeedbackService {

    private final FeedbackRepository feedbackRepository;
    private final OrderRepository orderRepository;

    @Override
    public FeedbackResponse createFeedback(
            CreateFeedbackRequest request
    ) {

        OrderEntity order =
                orderRepository
                        .findById(request.getOrderId())
                        .orElseThrow();

        if (feedbackRepository
                .findByOrderOrderId(
                        request.getOrderId()
                )
                .isPresent()) {

            throw new RuntimeException(
                    "Feedback already exists"
            );
        }

        FeedbackEntity feedback =
                FeedbackEntity.builder()
                        .order(order)
                        .rating(
                                request.getRating()
                        )
                        .comment(
                                request.getComment()
                        )
                        .build();

        feedback = feedbackRepository.save(feedback);

        return FeedbackResponse.builder()
                .feedbackId(
                        feedback.getFeedbackId()
                )
                .orderId(
                        order.getOrderId()
                )
                .rating(
                        feedback.getRating()
                )
                .comment(
                        feedback.getComment()
                )
                .build();
    }

    @Override
    public FeedbackResponse getFeedbackByOrder(
            Long orderId
    ) {

        FeedbackEntity feedback =
                feedbackRepository
                        .findByOrderOrderId(orderId)
                        .orElseThrow();

        return FeedbackResponse.builder()
                .feedbackId(
                        feedback.getFeedbackId()
                )
                .orderId(orderId)
                .rating(
                        feedback.getRating()
                )
                .comment(
                        feedback.getComment()
                )
                .build();
    }
}