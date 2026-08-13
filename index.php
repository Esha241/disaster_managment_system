<?php
require_once 'db.php';

// ==========================================
// BACKEND HANDLERS (CRUD OPERATIONS)
// ==========================================

// --- 1. CREATE HANDLERS ---
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action'])) {

    // Feature 1: Create Disaster
    if ($_POST['action'] === 'create_disaster') {
        $stmt = $pdo->prepare("INSERT INTO disaster (Disaster_Name, Disaster_Type, Severity, Start_Date, Status, Description) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['disaster_name'], $_POST['disaster_type'], $_POST['severity'], $_POST['start_date'], $_POST['status'], $_POST['description']]);
        header('Location: index.php#disaster-management');
        exit;
    }

    // Feature 2: Create Victim
    if ($_POST['action'] === 'create_victim') {
        $stmt = $pdo->prepare("INSERT INTO victim (User_ID, Shelter_ID, Disaster_ID, First_Name, Last_Name, BDate, Medical_Status) VALUES (1, ?, ?, ?, ?, CURDATE(), ?)");
        $stmt->execute([$_POST['shelter_id'], $_POST['disaster_id'], $_POST['first_name'], $_POST['last_name'], $_POST['medical_status']]);
        header('Location: index.php#victim-shelter');
        exit;
    }

    // Feature 2: Create Missing Person
    if ($_POST['action'] === 'create_missing') {
        $stmt = $pdo->prepare("INSERT INTO missing_person (Disaster_ID, Victim_Name, Missing_Date, Last_Seen_Location, Status) VALUES (?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['disaster_id'], $_POST['victim_name'], $_POST['missing_date'], $_POST['last_seen_location'], $_POST['status']]);
        header('Location: index.php#victim-shelter');
        exit;
    }

    // Feature 3: Create Rescue Team
    if ($_POST['action'] === 'create_team') {
        $stmt = $pdo->prepare("INSERT INTO rescue_team (Team_Name, Leader_ID) VALUES (?, ?)");
        $stmt->execute([$_POST['team_name'], $_POST['leader_id']]);
        header('Location: index.php#volunteer-rescue');
        exit;
    }

    // Feature 4: Create Resource Batch
    if ($_POST['action'] === 'create_resource_batch') {
        $stmt = $pdo->prepare("INSERT INTO resource_batch (Resource_ID, Supplier, Quantity, Expiry_Date) VALUES (?, ?, ?, ?)");
        $stmt->execute([$_POST['resource_id'], $_POST['supplier'], $_POST['quantity'], $_POST['expiry_date'] ?: null]);
        header('Location: index.php#resource-donation');
        exit;
    }

    // Feature 4: Create Donation
    if ($_POST['action'] === 'create_donation') {
        $stmt = $pdo->prepare("INSERT INTO donation (Donor_ID, Disaster_ID, Donation_Type, Amount, Donation_Date) VALUES (?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['donor_id'], $_POST['disaster_id'], $_POST['donation_type'], $_POST['amount'], $_POST['donation_date']]);
        header('Location: index.php#resource-donation');
        exit;
    }

    // Feature 5: Create Emergency Request
    if ($_POST['action'] === 'create_emergency_request') {
        $stmt = $pdo->prepare("INSERT INTO emergency_request (Victim_ID, Request_Type, Priority, Status, Request_Date) VALUES (?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['victim_id'], $_POST['request_type'], $_POST['priority'], $_POST['status'], $_POST['request_date']]);
        header('Location: index.php#emergency-requests');
        exit;
    }

    // Feature 6: Create Damage Assessment
    if ($_POST['action'] === 'create_damage_assessment') {
        $stmt = $pdo->prepare("INSERT INTO damage_assessment (Disaster_ID, Area_ID, Damaged_Houses, Damaged_Roads, Estimated_Loss) VALUES (?, 101, ?, ?, ?)");
        $stmt->execute([$_POST['disaster_id'], $_POST['damaged_houses'], $_POST['damaged_roads'], $_POST['estimated_loss']]);
        header('Location: index.php#damage-assessment');
        exit;
    }

    // Feature 7: Create User
    if ($_POST['action'] === 'create_user') {
        $stmt = $pdo->prepare("INSERT INTO user (First_Name, Last_Name, Email_Address, Phone_Number, Password, Role_ID) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->execute([$_POST['first_name'], $_POST['last_name'], $_POST['email_address'], $_POST['phone_number'], $_POST['password'], $_POST['role_id']]);
        header('Location: index.php#register-user');
        exit;
    }

    // --- 2. UPDATE HANDLERS ---
    
    // Feature 5: Update Emergency Request Status
    if ($_POST['action'] === 'update_request_status') {
        $stmt = $pdo->prepare("UPDATE emergency_request SET Status = ? WHERE Request_ID = ?");
        $stmt->execute([$_POST['status'], $_POST['request_id']]);
        header('Location: index.php#emergency-requests');
        exit;
    }

    // Feature 1: Update Disaster Status
    if ($_POST['action'] === 'update_disaster_status') {
        $stmt = $pdo->prepare("UPDATE disaster SET Status = ?, Severity = ? WHERE Disaster_ID = ?");
        $stmt->execute([$_POST['status'], $_POST['severity'], $_POST['disaster_id']]);
        header('Location: index.php#disaster-management');
        exit;
    }
}

// --- 3. DELETE HANDLERS ---
if (isset($_GET['delete_entity']) && isset($_GET['id'])) {
    $entity = $_GET['delete_entity'];
    $id = (int)$_GET['id'];

    if ($entity === 'disaster') {
        $stmt = $pdo->prepare("DELETE FROM disaster WHERE Disaster_ID = ?");
        $stmt->execute([$id]);
        header('Location: index.php#disaster-management');
        exit;
    } elseif ($entity === 'victim') {
        $stmt = $pdo->prepare("DELETE FROM victim WHERE Victim_ID = ?");
        $stmt->execute([$id]);
        header('Location: index.php#victim-shelter');
        exit;
    } elseif ($entity === 'emergency_request') {
        $stmt = $pdo->prepare("DELETE FROM emergency_request WHERE Request_ID = ?");
        $stmt->execute([$id]);
        header('Location: index.php#emergency-requests');
        exit;
    } elseif ($entity === 'user') {
        $stmt = $pdo->prepare("DELETE FROM user WHERE User_ID = ?");
        $stmt->execute([$id]);
        header('Location: index.php#register-user');
        exit;
    }
}

// ==========================================
// DATA FETCHING (READ OPERATIONS)
// ==========================================

// Analytics / Metrics
$totalDisasters = $pdo->query("SELECT COUNT(*) FROM disaster")->fetchColumn();
$activeDisasters = $pdo->query("SELECT COUNT(*) FROM disaster WHERE Status='Active'")->fetchColumn();
$criticalDisasters = $pdo->query("SELECT COUNT(*) FROM disaster WHERE Severity='Critical'")->fetchColumn();

$totalRequests = $pdo->query("SELECT COUNT(*) FROM emergency_request")->fetchColumn();
$criticalRequests = $pdo->query("SELECT COUNT(*) FROM emergency_request WHERE Priority='Critical'")->fetchColumn();

$totalAssessments = $pdo->query("SELECT COUNT(*) FROM damage_assessment")->fetchColumn();
$totalEstimatedLoss = $pdo->query("SELECT COALESCE(SUM(Estimated_Loss), 0) FROM damage_assessment")->fetchColumn();

$totalUsers = $pdo->query("SELECT COUNT(*) FROM user")->fetchColumn();
$totalRoles = $pdo->query("SELECT COUNT(*) FROM role")->fetchColumn();

// Tables & Form Dropdowns
$disasters = $pdo->query("SELECT * FROM disaster")->fetchAll();
$disasterAreas = $pdo->query("SELECT * FROM disaster_area")->fetchAll();
$shelters = $pdo->query("SELECT * FROM shelter")->fetchAll();
$roles = $pdo->query("SELECT * FROM role")->fetchAll();
$skills = $pdo->query("SELECT * FROM skill")->fetchAll();
$resources = $pdo->query("SELECT * FROM resource")->fetchAll();
$victims = $pdo->query("SELECT v.*, s.Shelter_Name, s.Location, s.Capacity, s.Current_Occupacy FROM victim v JOIN shelter s ON v.Shelter_ID = s.Shelter_ID")->fetchAll();
$missingPersons = $pdo->query("SELECT * FROM missing_person")->fetchAll();
$volunteers = $pdo->query("SELECT v.*, u.First_Name, u.Last_Name, u.Email_Address, u.Phone_Number, s.Skill_Name FROM volunteer v JOIN user u ON v.User_ID = u.User_ID JOIN skill s ON v.Skill_ID = s.Skill_ID")->fetchAll();
$rescueTeams = $pdo->query("SELECT rt.*, u.First_Name, u.Last_Name, u.Phone_Number FROM rescue_team rt JOIN volunteer v ON rt.Leader_ID = v.Volunteer_ID JOIN user u ON v.User_ID = u.User_ID")->fetchAll();
$resourceBatches = $pdo->query("SELECT rb.*, r.Resource_Name, r.Category FROM resource_batch rb JOIN resource r ON rb.Resource_ID = r.Resource_ID")->fetchAll();
$donations = $pdo->query("SELECT d.*, dn.Organization_Name, dis.Disaster_Name FROM donation d JOIN donor dn ON d.Donor_ID = dn.Donor_ID JOIN disaster dis ON d.Disaster_ID = dis.Disaster_ID")->fetchAll();
$donors = $pdo->query("SELECT * FROM donor")->fetchAll();
$emergencyRequests = $pdo->query("SELECT er.*, v.First_Name, v.Last_Name FROM emergency_request er JOIN victim v ON er.Victim_ID = v.Victim_ID")->fetchAll();
$damageAssessments = $pdo->query("SELECT da.*, d.Disaster_Name FROM damage_assessment da JOIN disaster d ON da.Disaster_ID = d.Disaster_ID")->fetchAll();
$users = $pdo->query("SELECT u.*, r.Role_Name FROM user u LEFT JOIN role r ON u.Role_ID = r.Role_ID")->fetchAll();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Disaster Management System</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f8f9fa; color: #333; }
        .sidebar { height: 100%; width: 260px; position: fixed; top: 0; left: 0; background-color: #f1f3f5; padding-top: 20px; border-right: 1px solid #dee2e6; }
        .sidebar h3 { padding: 0 20px; font-size: 1.1rem; color: #495057; }
        .sidebar ul { list-style-type: none; padding: 0; margin: 0; }
        .sidebar li a { display: block; padding: 10px 20px; color: #212529; text-decoration: none; transition: background 0.2s; }
        .sidebar li a:hover { background-color: #e9ecef; }
        .main-content { margin-left: 260px; padding: 30px; }
        h1, h2, h3 { color: #1a1a1a; }
        .card-container { display: flex; gap: 20px; margin-bottom: 20px; }
        .metric-card { background: #ffffff; border: 1px solid #dee2e6; padding: 20px; border-radius: 8px; flex: 1; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }
        .metric-card h4 { margin: 0 0 10px 0; font-size: 0.9rem; color: #6c75d7; }
        .metric-card .value { font-size: 1.8rem; font-weight: bold; color: #212529; }
        table { width: 100%; border-collapse: collapse; background: #ffffff; margin-bottom: 20px; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #dee2e6; }
        th { background-color: #f1f3f5; color: #495057; }
        form { background: #ffffff; padding: 20px; border-radius: 8px; border: 1px solid #dee2e6; box-shadow: 0 2px 4px rgba(0,0,0,0.05); margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #495057; }
        input[type="text"], input[type="number"], input[type="date"], input[type="password"], select, textarea { width: 100%; padding: 8px 12px; border: 1px solid #ced4da; border-radius: 4px; box-sizing: border-box; }
        button { background-color: #007bff; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; font-size: 1rem; }
        button:hover { background-color: #0056b3; }
        .btn-danger { background-color: #dc3545; color: white; padding: 5px 10px; border-radius: 4px; text-decoration: none; font-size: 0.85rem; }
        .btn-danger:hover { background-color: #bd2130; }
        hr { border: 0; border-top: 1px solid #dee2e6; margin: 30px 0; }
    </style>
</head>
<body>

    <!-- SIDEBAR NAVIGATION -->
    <div class="sidebar">
        <h3>Core Features Navigation</h3>
        <ul>
            <li><a href="#disaster-management">1. Multi-Disaster Management</a></li>
            <li><a href="#victim-shelter">2. Victim, Shelter & Missing Persons</a></li>
            <li><a href="#volunteer-rescue">3. Volunteer & Rescue Teams</a></li>
            <li><a href="#resource-donation">4. Resource & Donation Tracking</a></li>
            <li><a href="#emergency-requests">5. Emergency Requests & Incident Reporting</a></li>
            <li><a href="#damage-assessment">6. Damage Assessment</a></li>
            <li><a href="#register-user">7. Register New User</a></li>
        </ul>
    </div>

    <!-- MAIN CONTENT AREA -->
    <div class="main-content">

        <h1>Disaster Relief & Emergency Resource System</h1>
        <hr>

        <!-- FEATURE 1: MULTI-DISASTER MANAGEMENT -->
        <section id="disaster-management">
            <h2>Multi-Disaster Management</h2>

            <div class="card-container">
                <div class="metric-card"><h4>Total Disasters</h4><div class="value"><?= $totalDisasters ?></div></div>
                <div class="metric-card"><h4>Active Disasters</h4><div class="value"><?= $activeDisasters ?></div></div>
                <div class="metric-card"><h4>Critical Severity</h4><div class="value"><?= $criticalDisasters ?></div></div>
            </div>

            <hr>
            <h3>Disaster Records Overview</h3>
            <table>
                <thead>
                    <tr><th>Disaster ID</th><th>Disaster Name</th><th>Disaster Type</th><th>Severity</th><th>Start Date</th><th>Status</th><th>Description</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($disasters as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Disaster_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Disaster_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Disaster_Type']) ?></td>
                            <td><?= htmlspecialchars($row['Severity']) ?></td>
                            <td><?= htmlspecialchars($row['Start_Date']) ?></td>
                            <td><?= htmlspecialchars($row['Status']) ?></td>
                            <td><?= htmlspecialchars($row['Description']) ?></td>
                            <td><a href="index.php?delete_entity=disaster&id=<?= $row['Disaster_ID'] ?>" class="btn-danger" onclick="return confirm('Delete this disaster?')">Delete</a></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <h3>Update Disaster Status</h3>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="update_disaster_status">
                <div class="form-group">
                    <label>Select Disaster</label>
                    <select name="disaster_id">
                        <?php foreach ($disasters as $d): ?>
                            <option value="<?= $d['Disaster_ID'] ?>"><?= htmlspecialchars($d['Disaster_Name']) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group">
                    <label>Severity</label>
                    <select name="severity"><option>Low</option><option>Medium</option><option>High</option><option>Critical</option></select>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select name="status"><option>Active</option><option>Under Control</option><option>Resolved</option><option>Monitoring</option></select>
                </div>
                <button type="submit">Update Status</button>
            </form>

            <hr>
            <h3>Register a New Disaster</h3>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_disaster">
                <div class="form-group"><label>Disaster Name</label><input type="text" name="disaster_name" required></div>
                <div class="form-group"><label>Disaster Type</label>
                    <select name="disaster_type"><option>Cyclone</option><option>Flood</option><option>Landslide</option><option>Heatwave</option><option>Fire</option><option>Earthquake</option><option>Tornado</option></select>
                </div>
                <div class="form-group"><label>Severity</label>
                    <select name="severity"><option>Low</option><option>Medium</option><option>High</option><option>Critical</option></select>
                </div>
                <div class="form-group"><label>Start Date</label><input type="date" name="start_date" required></div>
                <div class="form-group"><label>Status</label>
                    <select name="status"><option>Active</option><option>Under Control</option><option>Closed</option><option>Monitoring</option></select>
                </div>
                <div class="form-group"><label>Description</label><textarea name="description" rows="4"></textarea></div>
                <button type="submit">Save Disaster</button>
            </form>
        </section>

        <hr>

        <!-- FEATURE 2: VICTIM & SHELTER MANAGEMENT -->
        <section id="victim-shelter">
            <h2>Victim, Shelter & Missing Person Management</h2>

            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_victim">
                <h3>Register a New Victim</h3>
                <div class="form-group"><label>First Name</label><input type="text" name="first_name" required></div>
                <div class="form-group"><label>Last Name</label><input type="text" name="last_name" required></div>
                <div class="form-group"><label>Medical Status</label>
                    <select name="medical_status"><option>Stable</option><option>Critical</option><option>Injured</option><option>Healthy</option></select>
                </div>
                <div class="form-group"><label>Associated Disaster</label>
                    <select name="disaster_id">
                        <?php foreach ($disasters as $d): ?><option value="<?= $d['Disaster_ID'] ?>"><?= htmlspecialchars($d['Disaster_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Allocate Shelter</label>
                    <select name="shelter_id">
                        <?php foreach ($shelters as $s): ?><option value="<?= $s['Shelter_ID'] ?>"><?= htmlspecialchars($s['Shelter_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <button type="submit">Register Victim</button>
            </form>

            <hr>
            <h3>Victim Shelter Allocations Table</h3>
            <table>
                <thead>
                    <tr><th>Victim ID</th><th>First Name</th><th>Last Name</th><th>Shelter Name</th><th>Location</th><th>Medical Status</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($victims as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Victim_ID']) ?></td>
                            <td><?= htmlspecialchars($row['First_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Shelter_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Location']) ?></td>
                            <td><?= htmlspecialchars($row['Medical_Status']) ?></td>
                            <td><a href="index.php?delete_entity=victim&id=<?= $row['Victim_ID'] ?>" class="btn-danger" onclick="return confirm('Remove victim?')">Delete</a></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <hr>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_missing">
                <h3>Record a Missing Person</h3>
                <div class="form-group"><label>Missing Person Name</label><input type="text" name="victim_name" required></div>
                <div class="form-group"><label>Associated Disaster Event</label>
                    <select name="disaster_id">
                        <?php foreach ($disasters as $d): ?><option value="<?= $d['Disaster_ID'] ?>"><?= htmlspecialchars($d['Disaster_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Missing Date</label><input type="date" name="missing_date" required></div>
                <div class="form-group"><label>Last Seen Location</label><input type="text" name="last_seen_location" required></div>
                <div class="form-group"><label>Status</label>
                    <select name="status"><option>Missing</option><option>Searching</option><option>Found</option></select>
                </div>
                <button type="submit">Save Missing Person Record</button>
            </form>

            <hr>
            <h3>Missing Persons & Reunification Table</h3>
            <table>
                <thead>
                    <tr><th>Missing ID</th><th>Disaster ID</th><th>Victim Name</th><th>Missing Date</th><th>Last Seen Location</th><th>Status</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($missingPersons as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Missing_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Disaster_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Victim_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Missing_Date']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Seen_Location']) ?></td>
                            <td><?= htmlspecialchars($row['Status']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </section>

        <hr>

        <!-- FEATURE 3: VOLUNTEER & RESCUE TEAM MANAGEMENT -->
        <section id="volunteer-rescue">
            <h2>Smart Volunteer & Rescue Team Management</h2>

            <h3>Registered Volunteers & Skills</h3>
            <table>
                <thead>
                    <tr><th>Volunteer ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Phone</th><th>Availability</th><th>Skill</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($volunteers as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Volunteer_ID']) ?></td>
                            <td><?= htmlspecialchars($row['First_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Email_Address']) ?></td>
                            <td><?= htmlspecialchars($row['Phone_Number']) ?></td>
                            <td><?= htmlspecialchars($row['Availability']) ?></td>
                            <td><?= htmlspecialchars($row['Skill_Name']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_team">
                <h3>Form a New Rescue Team</h3>
                <div class="form-group"><label>Rescue Team Name</label><input type="text" name="team_name" required></div>
                <div class="form-group"><label>Assign Team Leader</label>
                    <select name="leader_id">
                        <?php foreach ($volunteers as $v): ?><option value="<?= $v['Volunteer_ID'] ?>"><?= htmlspecialchars($v['First_Name']) ?> <?= htmlspecialchars($v['Last_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <button type="submit">Create Rescue Team</button>
            </form>

            <hr>
            <h3>Active Rescue Teams</h3>
            <table>
                <thead>
                    <tr><th>Team ID</th><th>Team Name</th><th>Leader First Name</th><th>Leader Last Name</th><th>Leader Phone</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($rescueTeams as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Team_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Team_Name']) ?></td>
                            <td><?= htmlspecialchars($row['First_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Phone_Number']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </section>

        <hr>

        <!-- FEATURE 4: RELIEF RESOURCE & DONATION TRACKING -->
        <section id="resource-donation">
            <h2>Relief Resource & Donation Tracking</h2>

            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_resource_batch">
                <h3>Register New Resource Batch</h3>
                <div class="form-group"><label>Select Resource Item</label>
                    <select name="resource_id">
                        <?php foreach ($resources as $res): ?><option value="<?= $res['Resource_ID'] ?>"><?= htmlspecialchars($res['Resource_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Supplier Name</label><input type="text" name="supplier" required></div>
                <div class="form-group"><label>Quantity</label><input type="number" name="quantity" min="1" value="1" required></div>
                <div class="form-group"><label>Expiry Date</label><input type="date" name="expiry_date"></div>
                <button type="submit">Save Resource Batch</button>
            </form>

            <hr>
            <h3>Resource Batches & Inventory Table</h3>
            <table>
                <thead>
                    <tr><th>Batch ID</th><th>Resource Name</th><th>Category</th><th>Supplier</th><th>Quantity</th><th>Expiry Date</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($resourceBatches as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Batch_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Resource_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Category']) ?></td>
                            <td><?= htmlspecialchars($row['Supplier']) ?></td>
                            <td><?= htmlspecialchars($row['Quantity']) ?></td>
                            <td><?= htmlspecialchars($row['Expiry_Date'] ?? 'N/A') ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <hr>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_donation">
                <h3>Record a New Donation</h3>
                <div class="form-group"><label>Select Donor</label>
                    <select name="donor_id">
                        <?php foreach ($donors as $dn): ?><option value="<?= $dn['Donor_ID'] ?>"><?= htmlspecialchars($dn['Organization_Name'] ?? 'Donor #' . $dn['Donor_ID']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Select Target Disaster</label>
                    <select name="disaster_id">
                        <?php foreach ($disasters as $d): ?><option value="<?= $d['Disaster_ID'] ?>"><?= htmlspecialchars($d['Disaster_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Donation Type</label><input type="text" name="donation_type" placeholder="e.g., Financial, Food Supplies" required></div>
                <div class="form-group"><label>Amount / Value</label><input type="number" name="amount" min="0" value="1000" required></div>
                <div class="form-group"><label>Donation Date</label><input type="date" name="donation_date" required></div>
                <button type="submit">Save Donation Record</button>
            </form>

            <hr>
            <h3>Donations Record Table</h3>
            <table>
                <thead>
                    <tr><th>Donation ID</th><th>Organization / Donor</th><th>Disaster Name</th><th>Donation Type</th><th>Amount</th><th>Donation Date</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($donations as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Donation_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Organization_Name'] ?? 'Individual Donor') ?></td>
                            <td><?= htmlspecialchars($row['Disaster_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Donation_Type']) ?></td>
                            <td>$<?= number_format($row['Amount'], 2) ?></td>
                            <td><?= htmlspecialchars($row['Donation_Date']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </section>

        <hr>

        <!-- FEATURE 5: EMERGENCY REQUESTS & INCIDENT REPORTING -->
        <section id="emergency-requests">
            <h2>Emergency Requests & Incident Reporting</h2>

            <div class="card-container">
                <div class="metric-card"><h4>Total Requests</h4><div class="value"><?= $totalRequests ?></div></div>
                <div class="metric-card"><h4>Critical Priority</h4><div class="value"><?= $criticalRequests ?></div></div>
            </div>

            <hr>
            <h3>Live Emergency Request Feed Table</h3>
            <table>
                <thead>
                    <tr><th>Request ID</th><th>First Name</th><th>Last Name</th><th>Request Type</th><th>Priority</th><th>Status</th><th>Request Date</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($emergencyRequests as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Request_ID']) ?></td>
                            <td><?= htmlspecialchars($row['First_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Request_Type']) ?></td>
                            <td><?= htmlspecialchars($row['Priority']) ?></td>
                            <td><?= htmlspecialchars($row['Status']) ?></td>
                            <td><?= htmlspecialchars($row['Request_Date']) ?></td>
                            <td><a href="index.php?delete_entity=emergency_request&id=<?= $row['Request_ID'] ?>" class="btn-danger" onclick="return confirm('Delete request?')">Delete</a></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <hr>
            <h3>Update Emergency Request Status</h3>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="update_request_status">
                <div class="form-group"><label>Select Request ID</label>
                    <select name="request_id">
                        <?php foreach ($emergencyRequests as $er): ?>
                            <option value="<?= $er['Request_ID'] ?>">Request #<?= $er['Request_ID'] ?> - <?= htmlspecialchars($er['First_Name']) ?> (<?= htmlspecialchars($er['Status']) ?>)</option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>New Status</label>
                    <select name="status"><option>Pending</option><option>In Progress</option><option>Resolved</option></select>
                </div>
                <button type="submit">Update Status</button>
            </form>

            <hr>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_emergency_request">
                <h3>Register New Emergency Request</h3>
                <div class="form-group"><label>Select Victim</label>
                    <select name="victim_id">
                        <?php foreach ($victims as $v): ?><option value="<?= $v['Victim_ID'] ?>"><?= htmlspecialchars($v['First_Name']) ?> <?= htmlspecialchars($v['Last_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Request Type</label>
                    <select name="request_type"><option>Medical Assistance</option><option>Food Supply</option><option>Shelter Support</option><option>Baby Food</option><option>Drinking Water</option></select>
                </div>
                <div class="form-group"><label>Priority</label>
                    <select name="priority"><option>Low</option><option>Medium</option><option>High</option><option>Critical</option></select>
                </div>
                <div class="form-group"><label>Initial Status</label>
                    <select name="status"><option>Pending</option><option>In Progress</option></select>
                </div>
                <div class="form-group"><label>Request Date</label><input type="date" name="request_date" required></div>
                <button type="submit">Submit Emergency Request</button>
            </form>
        </section>

        <hr>

        <!-- FEATURE 6: RECOVERY & DAMAGE ASSESSMENT -->
        <section id="damage-assessment">
            <h2>Damage Assessment</h2>

            <div class="card-container">
                <div class="metric-card"><h4>Total Assessments</h4><div class="value"><?= $totalAssessments ?></div></div>
                <div class="metric-card"><h4>Total Estimated Financial Loss</h4><div class="value">$<?= number_format($totalEstimatedLoss, 2) ?></div></div>
            </div>

            <hr>
            <h3>Infrastructure Damage & Analytical Reports Table</h3>
            <table>
                <thead>
                    <tr><th>Assessment ID</th><th>Disaster Name</th><th>Damaged Houses</th><th>Damaged Roads</th><th>Estimated Loss</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($damageAssessments as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['Assessment_ID']) ?></td>
                            <td><?= htmlspecialchars($row['Disaster_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Damaged_Houses']) ?></td>
                            <td><?= htmlspecialchars($row['Damaged_Roads']) ?></td>
                            <td>$<?= number_format($row['Estimated_Loss'], 2) ?></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>

            <hr>
            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_damage_assessment">
                <h3>Register New Damage Assessment</h3>
                <div class="form-group"><label>Select Disaster</label>
                    <select name="disaster_id">
                        <?php foreach ($disasters as $d): ?><option value="<?= $d['Disaster_ID'] ?>"><?= htmlspecialchars($d['Disaster_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <div class="form-group"><label>Damaged Houses Count</label><input type="number" name="damaged_houses" min="0" value="0" required></div>
                <div class="form-group"><label>Damaged Roads Count</label><input type="number" name="damaged_roads" min="0" value="0" required></div>
                <div class="form-group"><label>Estimated Loss Amount ($)</label><input type="number" name="estimated_loss" min="0" value="1000" required></div>
                <button type="submit">Save Damage Assessment</button>
            </form>
        </section>

        <hr>

        <!-- FEATURE 7: REGISTER NEW USER & DIRECTORY -->
        <section id="register-user">
            <h2>Register New System User & Directory</h2>

            <form method="POST" action="index.php">
                <input type="hidden" name="action" value="create_user">
                <h3>Registration Form</h3>
                <div class="form-group"><label>First Name</label><input type="text" name="first_name" required></div>
                <div class="form-group"><label>Last Name</label><input type="text" name="last_name" required></div>
                <div class="form-group"><label>Email Address</label><input type="text" name="email_address" required></div>
                <div class="form-group"><label>Phone Number</label><input type="text" name="phone_number" required></div>
                <div class="form-group"><label>Password</label><input type="password" name="password" required></div>
                <div class="form-group"><label>System Role</label>
                    <select name="role_id">
                        <?php foreach ($roles as $r): ?><option value="<?= $r['Role_ID'] ?>"><?= htmlspecialchars($r['Role_Name']) ?></option><?php endforeach; ?>
                    </select>
                </div>
                <button type="submit">Register User</button>
            </form>

            <hr>
            <h3>Current System Users Directory</h3>
            <div class="card-container">
                <div class="metric-card"><h4>Total Registered Users</h4><div class="value"><?= $totalUsers ?></div></div>
                <div class="metric-card"><h4>Total Roles Managed</h4><div class="value"><?= $totalRoles ?></div></div>
            </div>
            <table>
                <thead>
                    <tr><th>User ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Phone</th><th>Role Name</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <?php foreach ($users as $row): ?>
                        <tr>
                            <td><?= htmlspecialchars($row['User_ID']) ?></td>
                            <td><?= htmlspecialchars($row['First_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Last_Name']) ?></td>
                            <td><?= htmlspecialchars($row['Email_Address']) ?></td>
                            <td><?= htmlspecialchars($row['Phone_Number']) ?></td>
                            <td><?= htmlspecialchars($row['Role_Name'] ?? 'Unassigned') ?></td>
                            <td><a href="index.php?delete_entity=user&id=<?= $row['User_ID'] ?>" class="btn-danger" onclick="return confirm('Delete user?')">Delete</a></td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </section>

    </div>

</body>
</html>