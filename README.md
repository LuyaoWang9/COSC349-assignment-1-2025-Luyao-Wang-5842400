# COSC349-assignment-1-2025-Luyao-Wang-5842400
Author: Luyao Wang — Student Number: 5842400
COSC349 — Assignment 1

Shared Expense Manager
This project implements a Shared Expense Manager using Vagrant + VirtualBox.
- db VM — MySQL database with preloaded schema and seed data
- frontend VM — Flask web app where flatmates can add, list, and delete bills
- dashboard VM — Flask web app for the owner to view totals and a chart summary

Architecture
- db (192.168.56.10)
    - Runs MySQL 8
    - Loads schema and sample rows from db/init.sql
    - Creates database expenses and user expense_user with password password
- frontend (192.168.56.11)
    - Runs a Flask app on port 5050 (forwarded to host)
    - Features:
        - Add new bills (name, amount, description)
        - View all bills in a Bootstrap-styled table
        - Delete bills with confirmation modal
        - Health check endpoint (/health)
- dashboard (192.168.56.12)
    - Runs a Flask app on port 6000 (forwarded to host as 6060)
    - Features:
        - Summary totals per flatmate
        - Interactive bar chart (Chart.js) pulling data from /summary API
        - Fallback table view
        - Health check endpoint (/health)

File Structure
shared-expense-manager/
├── Vagrantfile
├── README.md
├── db/
│   ├── init.sql
│   └── provision_db.sh
├── frontend/
│   ├── app.py
│   ├── requirements.txt
│   ├── provision_frontend.sh
│   └── templates/
│       └── index.html
└── dashboard/
    ├── dashboard.py
    ├── requirements.txt
    ├── provision_dashboard.sh
    └── templates/
        └── dashboard.html

Prerequisites
- Vagrant
- VirtualBox

Start the environment
vagrant up
(This creates and provisions all three VMs. On success, services will be running automatically.)

Access the applications
Frontend → http://localhost:5050
Dashboard → http://localhost:6060

Stopping the environment
vagrant halt

Destroying the VMs
vagrant destroy -f

Features
- Add bills with name, amount, and description
- List bills with Bootstrap table styling
- Delete bills (with confirmation modal)
- Dashboard totals per flatmate (table + chart)
- Health checks for quick debugging
- Automated provisioning — single vagrant up does everything

Testing
- Verified init.sql loads correctly into MySQL
- Added test bills via the frontend → confirmed they appear in both UI and dashboard
- Deleted a bill via frontend → confirmed removal from database and dashboard
- Checked /health endpoints on frontend, dashboard, and db connections



