/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dto.SubscriptionPlanDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

/**
 *
 * @author MINH NHUT
 */
public class SubscriptionPlanDAO { 
    public List<SubscriptionPlanDTO> getAllActivePlans() throws SQLException, Exception {
        String sql = "SELECT * FROM SubscriptionPlans WHERE IsActive = 1 ORDER BY MonthlyFee ASC";
        List<SubscriptionPlanDTO> plans = new ArrayList<>();
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                SubscriptionPlanDTO plan = new SubscriptionPlanDTO();
                plan.setPlanId(java.util.UUID.fromString(rs.getString("PlanId")));
                plan.setPlanName(rs.getString("PlanName"));
                plan.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                plan.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                plan.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                plan.setDescription(rs.getString("Description"));
                plan.setFeatures(rs.getString("Features"));
                plan.setIsActive(rs.getBoolean("IsActive"));
                plan.setCreatedAt(rs.getTimestamp("CreatedAt"));
                plan.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                plans.add(plan);
            }
        }
        return plans;
    }
    
    public SubscriptionPlanDTO getPlanById(String planId) throws SQLException, Exception {
        String sql = "SELECT * FROM SubscriptionPlans WHERE PlanId = ? AND IsActive = 1";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, planId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                SubscriptionPlanDTO plan = new SubscriptionPlanDTO();
                plan.setPlanId(java.util.UUID.fromString(rs.getString("PlanId")));
                plan.setPlanName(rs.getString("PlanName"));
                plan.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                plan.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                plan.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                plan.setDescription(rs.getString("Description"));
                plan.setFeatures(rs.getString("Features"));
                plan.setIsActive(rs.getBoolean("IsActive"));
                plan.setCreatedAt(rs.getTimestamp("CreatedAt"));
                plan.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                return plan;
            }
        }
        return null;
    }
}