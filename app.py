"""AI Link Building Automation System - start page. Run with run.bat (or: streamlit run app.py)."""
import streamlit as st

from core import db
from ui import backlinks_page, backup_page, dashboard, excel_page, projects_page, report_page

st.set_page_config(page_title="Link Building Automation", page_icon="🔗", layout="wide")
db.init_db()

PAGES = {
    "📊 Dashboard": dashboard.render,
    "📁 Projects": projects_page.render,
    "🔗 Backlinks": backlinks_page.render,
    "📥 Excel Import / Export": excel_page.render,
    "📝 Daily Report": report_page.render,
    "💾 Backup & Data": backup_page.render,
}

with st.sidebar:
    st.title("🔗 Link Building")
    st.caption("Local SEO backlink manager")
    choice = st.radio("Go to", list(PAGES), label_visibility="collapsed")
    st.divider()
    st.caption("Phase 1 - Core application\nYour data stays on this PC.")

PAGES[choice]()
