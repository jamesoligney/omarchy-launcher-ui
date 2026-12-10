/* Generated from ~/.config/omarchy/themed/swaync.css.tpl on theme switch. */
:root {
  --cc-bg: rgba({{ background_rgb }}, 0.72);
  --noti-bg: {{ background_rgb }};
  --noti-bg-alpha: 0.72;
  --noti-border-color: rgba({{ foreground_rgb }}, 0.08);
  --noti-bg-darker: rgba({{ background_rgb }}, 0.9);
  --noti-bg-hover: rgba({{ accent_rgb }}, 0.14);
  --noti-bg-focus: rgba({{ accent_rgb }}, 0.18);
  --noti-close-bg: rgba({{ foreground_rgb }}, 0.1);
  --noti-close-bg-hover: rgba({{ accent_rgb }}, 0.35);
  --text-color: {{ foreground }};
  --bg-selected: {{ accent }};
  --border-radius: 16px;
  --notification-shadow: none;
  --font-size-summary: 17px;
  --font-size-body: 14px;
}
* { font-family: "SF Compact Display"; }
.notification-row .notification-background .notification { box-shadow: none; }
.notification-row .notification-background .notification.normal,
.notification-row .notification-background .notification.low { border-color: rgba({{ accent_rgb }}, 0.35); }
.notification-row .notification-background .notification.critical { border-color: {{ red }}; }
.notification-row .notification-background .notification .notification-default-action .notification-content { padding: 6px 8px; }
.notification-row .notification-background .notification .notification-default-action .notification-content .text-box .summary { color: {{ accent }}; font-weight: 500; }
.notification-row .notification-background .notification .notification-default-action .notification-content .text-box .time { color: rgba({{ foreground_rgb }}, 0.5); font-size: 13px; font-weight: normal; }
.control-center { background: var(--cc-bg); border: var(--border); border-radius: 16px; color: {{ foreground }}; }
.widget-title > button { background: rgba({{ foreground_rgb }}, 0.08); color: {{ foreground }}; border: none; box-shadow: none; }
.widget-title > button:hover { background: var(--noti-bg-hover); }
.widget-dnd switch { background: rgba({{ foreground_rgb }}, 0.15); }
.widget-dnd switch:checked { background: {{ accent }}; }
.widget-dnd switch slider { background: {{ foreground }}; }
