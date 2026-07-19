package com.store.backend_api.repository;

import com.store.backend_api.entity.StaffEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface StaffRepository
        extends JpaRepository<StaffEntity, Long> {

    List<StaffEntity> findByStoreStoreId(Integer storeId);

    @Query("""
            SELECT s
            FROM StaffEntity s
            WHERE
            LOWER(s.user.fullName)
            LIKE LOWER(CONCAT('%',:keyword,'%'))

            OR

            LOWER(s.user.phoneNumber)
            LIKE LOWER(CONCAT('%',:keyword,'%'))

            OR

            LOWER(s.position)
            LIKE LOWER(CONCAT('%',:keyword,'%'))
            """)
    List<StaffEntity> searchStaff(
            String keyword
    );
    @Query("""
SELECT COUNT(s)
FROM StaffEntity s
WHERE s.user.status =
com.store.backend_api.entity.enums.UserStatus.Active
""")
    Long getTotalStaff();

}