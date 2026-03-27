<%@page import="com.sporty.model.User"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sales Dashboard</title>
        <style>
            :root {
                --primary-color: #4361ee;
                --secondary-color: #3f37c9;
                --accent-color: #4895ef;
                --light-color: #f8f9fa;
                --dark-color: #212529;
                --success-color: #4cc9f0;
                --warning-color: #f72585;
                --border-radius: 8px;
                --box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                --transition: all 0.3s ease;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f5f7fa;
                color: var(--dark-color);
                margin: 0;
                padding: 0;
            }

            .sales-container {
                max-width: 1400px;
                margin: 0 auto;
            }

            .page-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;

            }

            .page-title {
                font-size: 28px;
                font-weight: 600;
                color: var(--dark-color);
                margin: 0;
            }

            .filters-container {
                display: flex;
                gap: 20px;
                margin-bottom: 30px;
                flex-wrap: wrap;
            }

            .filter-group {
                flex: 1;
                min-width: 200px;
            }

            .filter-label {
                display: block;
                margin-bottom: 8px;
                font-weight: 500;
                font-size: 14px;
                color: #6c757d;
            }

            .filter-select, .filter-date {
                width: 70%;
                padding: 10px 15px;
                border: 1px solid #e0e0e0;
                border-radius: var(--border-radius);
                background-color: white;
                font-size: 14px;
                transition: var(--transition);
                box-shadow: var(--box-shadow);
            }

            .filter-select:focus, .filter-date:focus {
                outline: none;
                border-color: var(--accent-color);
                box-shadow: 0 0 0 3px rgba(72, 149, 239, 0.2);
            }

            .metrics-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 20px;
                margin-bottom: 30px;
            }

            .metric-card {
                background: white;
                border-radius: var(--border-radius);
                padding: 20px;
                box-shadow: var(--box-shadow);
                transition: var(--transition);
            }

            .metric-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            }

            .metric-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 15px;
            }

            .metric-title {
                font-size: 16px;
                color: #6c757d;
                font-weight: 500;
            }

            .metric-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
            }

            .metric-icon.revenue {
                background-color: var(--primary-color);
            }

            .metric-icon.orders {
                background-color: var(--success-color);
            }

            .metric-icon.avg {
                background-color: var(--warning-color);
            }

            .metric-value {
                font-size: 28px;
                font-weight: 700;
                margin-bottom: 5px;
            }

            .metric-change {
                font-size: 14px;
                color: #28a745;
                display: flex;
                align-items: center;
            }

            .metric-change.negative {
                color: #dc3545;
            }

            .graph-container {
                background: white;
                border-radius: var(--border-radius);
                padding-left: 5%;
                padding-right: 5%;
                box-shadow: var(--box-shadow);
                margin-bottom: 30px;
                padding-bottom: 30px;
                height: 100%;
            }

            .graph-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }

            .graph-title {
                font-size: 18px;
                font-weight: 600;
            }

            .graph-placeholder {
                background-color: #f8f9fa;
                border: 1px dashed #dee2e6;
                border-radius: var(--border-radius);
                height: 400px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #6c757d;
                font-size: 16px;
            }

            @media (max-width: 768px) {
                .filters-container {
                    flex-direction: column;
                }

                .metrics-container {
                    grid-template-columns: 1fr;
                }
            }
            .clear-btn {
                padding: 10px 15px;
                background-color: #4BACFF;
                color: white;
                border: none;
                border-radius: var(--border-radius);
                cursor: pointer;
                font-size: 14px;
                box-shadow: var(--box-shadow);
                transition: var(--transition);
            }

            .clear-btn:hover {
                background-color: #2F9EFF;
                transform: translateY(-2px);
            }
            .nav-container {
                width: 100%;
                background-color: #2c3e50;
                padding: 24px 0;
                position: sticky;
                top: 0;
                z-index: 1000;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            .nav-center {
                max-width: 1200px;
                margin: 0 auto;
                display: flex;
                justify-content: center;
            }

            .nav-links {
                display: flex;
                gap: 15px;
                padding: 0 20px;
            }

            .nav-links a {
                color: white;
                text-decoration: none;
                padding: 10px 20px;
                border-radius: 4px;
                transition: all 0.3s ease;
                font-size: 16px;
                white-space: nowrap;
            }

            .nav-links a:hover {
                background-color: #34495e;
                transform: translateY(-2px);
            }

            .nav-links a.active {
                background-color: #3498db;
                font-weight: bold;
            }

        </style>
        <% double totalRevenue = (double) request.getAttribute("totalRevenue");
            List<Object[]> dailyRevenue = (List<Object[]>) request.getAttribute("DailyRevenue");
            List<Object[]> topProduct = (List<Object[]>) request.getAttribute("topProduct");
            long totalOrder = (long) request.getAttribute("totalOrder");%>
        <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
        <script type="text/javascript">
            google.charts.load('current', {'packages': ['corechart']});
            google.charts.setOnLoadCallback(drawChart);

            function drawChart() {
                var data = google.visualization.arrayToDataTable([
                    ['Year', 'Sales'],
            <%if (dailyRevenue != null && !dailyRevenue.isEmpty()) {
                    for (Object[] o : dailyRevenue) {%>
                    ['<%=o[0]%>', <%=o[1]%>],
            <%}
            } else {%>
                    ['-', 0],
            <%}%>
                ]);

                var options = {
                    title: 'Sales Performance',
                    curveType: 'function',
                    legend: {position: 'bottom'}
                };

                var chart = new google.visualization.LineChart(document.getElementById('curve_chart'));

                chart.draw(data, options);
            }
        </script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>
    <body>
        <%
            User user = (User) session.getAttribute("user");
        %>
        <div class="nav-container">
            <div class="nav-center">
                <div class="nav-links">
                    <a href="../Home.jsp" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        <i class="fas fa-exchange-alt"></i><span> User Mode</span>
                    </a>
                    <%if (user.getRole().equals("Admin")) {%>
                    <a href="SalesReport" class="${param.activePage == 'salesreport' ? 'active' : ''}">
                        Sales Report
                    </a>
                    <%}%>
                    <a href="AddProduct.jsp" class="${param.activePage == 'addproduct' ? 'active' : ''}">
                        Add Product
                    </a>
                    <a href="AddUser.jsp" class="${param.activePage == 'adduser' ? 'active' : ''}">
                        Add User
                    </a>
                    <a href="ProductList" class="${param.activePage == 'productlist' ? 'active' : ''}">
                        Product List
                    </a>
                    <a href="UserList" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        User List
                    </a>
                    <a href="staffdeliverystatus" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        Shipment
                    </a>
                    <a href="Profile?id=<%=user.getUserId()%>&mode=profile" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        Profile
                    </a>


                    <a href="../Logout" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        <i class="fas fa-sign-out-alt"></i><span>Logout</span>
                    </a>
                </div>
            </div>
        </div>
        <div class="sales-container">
            <div class="page-header">
                <h1 class="page-title">Sales Report</h1>
            </div>

            <div class="filters-container">
                <div class="filter-group">
                    <%List<String> catList = (List<String>) request.getAttribute("catList");%>
                    <label for="category" class="filter-label">Category</label>
                    <select id="category" class="filter-select">
                        <option value="">All Categories</option>
                        <%
                            if (catList != null) {
                                for (String cat : catList) {%>
                        <option value = "<%=cat%>" > <%=cat%></option>

                        <% }
                            }%>
                    </select>
                </div>

                <div class="filter-group">
                    <label for="date-from" class="filter-label">Date From</label>
                    <input type="date" id="date-from" class="filter-date">
                </div>

                <div class="filter-group">
                    <label for="date-to" class="filter-label">Date To</label>
                    <input type="date" id="date-to" class="filter-date">
                </div>
                <div class="filter-group" style="align-self: flex-end;">
                    <button id="clear-dates" class="clear-btn">Clear Date Filter</button>
                </div>

            </div>

            <div class="metrics-container">
                <div class="metric-card">
                    <div class="metric-header">
                        <span class="metric-title">Total Revenue</span>
                        <div class="metric-icon revenue">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <line x1="12" y1="1" x2="12" y2="23"></line>
                            <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                            </svg>
                        </div>
                    </div>
                    <div class="metric-value">RM<%=String.format("%.2f", totalRevenue)%></div>

                </div>

                <div class="metric-card">
                    <div class="metric-header">
                        <span class="metric-title">Total Orders</span>
                        <div class="metric-icon orders">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="9" cy="21" r="1"></circle>
                            <circle cx="20" cy="21" r="1"></circle>
                            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                            </svg>
                        </div>
                    </div>
                    <div class="metric-value"><%=totalOrder%></div>

                </div>
            </div>
        </div>

        <div class="graph-container">
            <div class="graph-header">
                <h2 class="graph-title">Sales Overview</h2>
            </div>
            <div class="graph-placeholder" id="curve_chart">
                <!-- You can replace this with your actual chart implementation -->
                <!-- Popular options: Chart.js, D3.js, Highcharts, etc. -->
            </div>
        </div>
        <div style="background: white;
             border-radius: var(--border-radius);
             padding: 20px;
             box-shadow: var(--box-shadow);
             margin-bottom: 30px;
             ">
            <div class="graph-header">
                <h2 class="graph-title">Top Selling Products</h2>
            </div>

            <% if (topProduct != null && !topProduct.isEmpty()) { %>
            <table style="width: 100%; border-collapse: collapse; margin-top: 15px;">
                <thead>
                    <tr style="background-color: #f8f9fa; border-bottom: 2px solid #e0e0e0;">
                        <th style="padding: 12px 15px; text-align: left; font-weight: 600; color: #6c757d;">ID</th>
                        <th style="padding: 12px 15px; text-align: left; font-weight: 600; color: #6c757d;">Product Name</th>
                        <th style="padding: 12px 15px; text-align: right; font-weight: 600; color: #6c757d;">Quantity Sold</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Object[] product : topProduct) {%>
                    <tr style="border-bottom: 1px solid #e0e0e0; transition: var(--transition);">
                        <td style="padding: 12px 15px; font-weight: 500;"><%= product[0]%></td>
                        <td style="padding: 12px 15px;"><%= product[1]%></td>
                        <td style="padding: 12px 15px; text-align: right; font-weight: 600; color: var(--primary-color);"><%= product[2]%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } else { %>
            <div class="graph-placeholder" style="height: 100px; display: flex; align-items: center; justify-content: center;">
                No top products data available
            </div>
            <% }%>
        </div>
    </div>
</body>
<script>
    // Parse URL parameters
    function getQueryParams() {
        const params = new URLSearchParams(window.location.search);
        return {
            category: params.get('category') || '',
            dateFrom: params.get('dateFrom') || '',
            dateTo: params.get('dateTo') || ''
        };
    }

    // Update query params and reload page
    function updateQueryParam(key, value) {
        const params = new URLSearchParams(window.location.search);
        if (value) {
            params.set(key, value);
        } else {
            params.delete(key);
        }
        window.location.search = params.toString();
    }

    // Set filter inputs based on query params
    function setFiltersFromParams() {
        const {category, dateFrom, dateTo} = getQueryParams();
        if (category)
            document.getElementById('category').value = category;
        if (dateFrom)
            document.getElementById('date-from').value = dateFrom;
        if (dateTo)
            document.getElementById('date-to').value = dateTo;
    }

    // Add event listeners to update URL on change
    function addFilterListeners() {
        document.getElementById('category').addEventListener('change', function () {
            updateQueryParam('category', this.value);
        });

        document.getElementById('date-from').addEventListener('change', function () {
            updateQueryParam('dateFrom', this.value);
        });

        document.getElementById('date-to').addEventListener('change', function () {
            updateQueryParam('dateTo', this.value);
        });
    }

    // Initialize on page load
    document.addEventListener('DOMContentLoaded', function () {
        setFiltersFromParams();
        addFilterListeners();
    });
    document.getElementById('clear-dates').addEventListener('click', function () {
        const params = new URLSearchParams(window.location.search);
        params.delete('dateFrom');
        params.delete('dateTo');
        window.location.search = params.toString();
    });
    function addFilterListeners() {
        const dateFromInput = document.getElementById('date-from');
        const dateToInput = document.getElementById('date-to');

        document.getElementById('category').addEventListener('change', function () {
            updateQueryParam('category', this.value);
        });

        dateFromInput.addEventListener('change', function () {
            const dateFrom = new Date(this.value);
            const dateTo = new Date(dateToInput.value);

            if (dateToInput.value && (dateFrom >= dateTo)) {
                alert("Start date must be before end date.");
                this.value = '';
                return;
            }

            updateQueryParam('dateFrom', this.value);
        });

        dateToInput.addEventListener('change', function () {
            const dateFrom = new Date(dateFromInput.value);
            const dateTo = new Date(this.value);

            if (dateFromInput.value && (dateTo <= dateFrom)) {
                alert("End date must be after start date.");
                this.value = '';
                return;
            }

            updateQueryParam('dateTo', this.value);
        });
    }


</script>

</html>