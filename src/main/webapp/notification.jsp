<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/16/2026
  Time: 3:47 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<div class="notifications-panel" style="background: transparent !important;">
    <div class="panel-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; padding-bottom: 12px; border-bottom: 1px solid rgba(255, 255, 255, 0.15);">

        <h1 style="margin: 0 !important; color: #ffffff !important; font-size: 1.6rem !important; font-weight: 700 !important; -webkit-text-fill-color: #ffffff !important;">Notifications</h1>

        <button class="mark-read-btn" onclick="alert('All marked as read!')" style="background: none !important; border: none !important; color: #00e5ff !important; font-weight: 600 !important; cursor: pointer !important; font-size: 0.9rem !important;">Mark all as read</button>
    </div>

    <div class="notification-list-stack" style="display: flex; flex-direction: column; gap: 15px;">

        <div class="notification-item" style="display: flex; gap: 15px; padding: 12px; border-radius: 8px; background-color: #fff5f5; border-left: 4px solid #d93025;">
            <div class="noti-icon-frame" style="color: #d93025; font-size: 1.2rem; display: flex; align-items: center;">
                <i class="fas fa-shield-alt"></i>
            </div>
            <div class="noti-text-stack" style="text-align: left;">
                <h4 style="margin: 0 0 4px 0; color: #001c3d; font-size: 0.95rem;">Security Alert</h4>
                <p style="margin: 0 0 6px 0; color: #475569; font-size: 0.85rem; line-height: 1.4;">New login detected from a Chrome browser on a Windows device.</p>
                <span class="noti-time-stamp" style="font-size: 0.75rem; color: #94a3b8;">Just Now</span>
            </div>
        </div>

        <div class="notification-item" style="display: flex; gap: 15px; padding: 12px; border-radius: 8px; background-color: #f0fdf4; border-left: 4px solid #16a34a;">
            <div class="noti-icon-frame" style="color: #16a34a; font-size: 1.2rem; display: flex; align-items: center;">
                <i class="fas fa-chart-line"></i>
            </div>
            <div class="noti-text-stack" style="text-align: left;">
                <h4 style="margin: 0 0 4px 0; color: #001c3d; font-size: 0.95rem;">Stock Market Update</h4>
                <p style="margin: 0 0 6px 0; color: #475569; font-size: 0.85rem; line-height: 1.4;">Your pinned portfolio watch stock jumped +4.2% following opening trading spikes.</p>
                <span class="noti-time-stamp" style="font-size: 0.75rem; color: #94a3b8;">2 hours ago</span>
            </div>
        </div>

        <div class="notification-item" style="display: flex; gap: 15px; padding: 12px; border-radius: 8px; background-color: #f8fafc; border-left: 4px solid #0070ba;">
            <div class="noti-icon-frame" style="color: #0070ba; font-size: 1.2rem; display: flex; align-items: center;">
                <i class="fas fa-paper-plane"></i>
            </div>
            <div class="noti-text-stack" style="text-align: left;">
                <h4 style="margin: 0 0 4px 0; color: #001c3d; font-size: 0.95rem;">Money Statement</h4>
                <p style="margin: 0 0 6px 0; color: #475569; font-size: 0.85rem; line-height: 1.4;">Successfully transferred NPR 5,000.00 to account reference ledger ID x8841.</p>
                <span class="noti-time-stamp" style="font-size: 0.75rem; color: #94a3b8;">Yesterday</span>
            </div>
        </div>

    </div>
</div>