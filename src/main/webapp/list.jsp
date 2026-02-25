<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Étudiants</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0A0F1E;
            --accent: #4F6EF7;
            --accent-light: #7B93FF;
            --surface: #F4F6FF;
            --card: #FFFFFF;
            --danger: #F24B4B;
            --success: #22C55E;
            --text-muted: #8492A6;
            --border: #E4E9F2;
        }
        body { font-family: 'DM Sans', sans-serif; background: var(--surface); min-height: 100vh; color: var(--primary); }

        .sidebar { width: 250px; min-height: 100vh; background: var(--primary); position: fixed; top: 0; left: 0; display: flex; flex-direction: column; z-index: 100; }
        .sidebar-brand { padding: 26px 22px 20px; border-bottom: 1px solid rgba(255,255,255,0.07); }
        .brand-icon { width: 38px; height: 38px; background: var(--accent); border-radius: 10px; display: flex; align-items: center; justify-content: center; margin-bottom: 12px; color: #fff; font-size: 1.1rem; }
        .sidebar-brand h1 { font-family: 'Syne', sans-serif; font-size: 1rem; font-weight: 700; color: #fff; margin: 0; }
        .sidebar-brand p { font-size: 0.68rem; color: rgba(255,255,255,0.32); margin: 3px 0 0; text-transform: uppercase; letter-spacing: 0.8px; }
        .sidebar-nav { padding: 18px 12px; flex: 1; }
        .nav-label { font-size: 0.62rem; text-transform: uppercase; letter-spacing: 1.2px; color: rgba(255,255,255,0.22); padding: 0 12px; margin: 14px 0 6px; }
        .nav-link-item { display: flex; align-items: center; gap: 10px; padding: 9px 12px; border-radius: 8px; color: rgba(255,255,255,0.48); text-decoration: none; font-size: 0.845rem; font-weight: 500; transition: all 0.2s; margin-bottom: 2px; }
        .nav-link-item:hover { background: rgba(255,255,255,0.06); color: rgba(255,255,255,0.85); }
        .nav-link-item.active { background: var(--accent); color: #fff; }
        .nav-link-item i { font-size: 1rem; width: 18px; text-align: center; }
        .sidebar-footer { padding: 14px; border-top: 1px solid rgba(255,255,255,0.07); }
        .user-card { display: flex; align-items: center; gap: 10px; padding: 10px 12px; border-radius: 10px; background: rgba(255,255,255,0.05); }
        .user-avatar { width: 32px; height: 32px; border-radius: 50%; background: linear-gradient(135deg, var(--accent), var(--accent-light)); display: flex; align-items: center; justify-content: center; color: #fff; font-size: 0.72rem; font-weight: 700; }
        .user-name { font-size: 0.8rem; color: rgba(255,255,255,0.78); font-weight: 500; }
        .user-role { font-size: 0.67rem; color: rgba(255,255,255,0.3); }

        .main-content { margin-left: 250px; min-height: 100vh; }
        .topbar { background: var(--card); border-bottom: 1px solid var(--border); padding: 16px 30px; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 50; }
        .topbar-title { font-family: 'Syne', sans-serif; font-size: 1.15rem; font-weight: 700; margin: 0; }
        .topbar-sub { font-size: 0.77rem; color: var(--text-muted); margin: 2px 0 0; }
        .btn-add { background: var(--accent); color: #fff; border: none; padding: 9px 18px; border-radius: 9px; font-size: 0.845rem; font-weight: 500; display: inline-flex; align-items: center; gap: 7px; text-decoration: none; transition: all 0.2s; box-shadow: 0 4px 12px rgba(79,110,247,0.3); }
        .btn-add:hover { background: #3d5ae6; color: #fff; transform: translateY(-1px); box-shadow: 0 6px 18px rgba(79,110,247,0.4); }
        .page-body { padding: 26px 30px; }

        .stat-card { background: var(--card); border-radius: 14px; padding: 20px 22px; border: 1px solid var(--border); display: flex; align-items: center; gap: 14px; transition: all 0.2s; }
        .stat-card:hover { transform: translateY(-2px); box-shadow: 0 8px 24px rgba(0,0,0,0.06); }
        .stat-icon { width: 46px; height: 46px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.2rem; flex-shrink: 0; }
        .stat-icon.blue { background: rgba(79,110,247,0.1); color: var(--accent); }
        .stat-icon.green { background: rgba(34,197,94,0.1); color: var(--success); }
        .stat-icon.purple { background: rgba(139,92,246,0.1); color: #8B5CF6; }
        .stat-value { font-family: 'Syne', sans-serif; font-size: 1.5rem; font-weight: 800; color: var(--primary); line-height: 1; }
        .stat-label { font-size: 0.74rem; color: var(--text-muted); margin-top: 3px; }

        .table-card { background: var(--card); border-radius: 16px; border: 1px solid var(--border); overflow: hidden; }
        .table-card-header { padding: 18px 24px; border-bottom: 1px solid var(--border); display: flex; align-items: center; justify-content: space-between; }
        .table-card-title { font-family: 'Syne', sans-serif; font-size: 0.95rem; font-weight: 700; margin: 0; }
        .badge-count { background: var(--surface); color: var(--accent); font-size: 0.72rem; font-weight: 600; padding: 3px 10px; border-radius: 20px; border: 1px solid var(--border); }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 10px; top: 50%; transform: translateY(-50%); color: var(--text-muted); font-size: 0.84rem; }
        .search-wrap input { padding: 7px 12px 7px 32px; border: 1px solid var(--border); border-radius: 8px; font-size: 0.82rem; background: var(--surface); color: var(--primary); outline: none; width: 200px; transition: all 0.2s; font-family: 'DM Sans', sans-serif; }
        .search-wrap input:focus { border-color: var(--accent); background: #fff; box-shadow: 0 0 0 3px rgba(79,110,247,0.1); }

        .students-table { margin: 0; }
        .students-table thead th { background: var(--surface); color: var(--text-muted); font-size: 0.69rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.8px; padding: 11px 20px; border: none; }
        .students-table tbody tr { border-bottom: 1px solid var(--border); transition: background 0.15s; }
        .students-table tbody tr:last-child { border: none; }
        .students-table tbody tr:hover { background: #FAFBFF; }
        .students-table td { padding: 13px 20px; vertical-align: middle; border: none; font-size: 0.865rem; }

        .student-id { font-family: 'Syne', sans-serif; font-weight: 700; color: var(--text-muted); font-size: 0.77rem; }
        .student-info { display: flex; align-items: center; gap: 10px; }
        .student-avatar { width: 34px; height: 34px; border-radius: 50%; background: linear-gradient(135deg, var(--accent), var(--accent-light)); display: flex; align-items: center; justify-content: center; color: #fff; font-size: 0.72rem; font-weight: 700; flex-shrink: 0; text-transform: uppercase; }
        .student-name { font-weight: 500; color: var(--primary); line-height: 1.2; }
        .student-prenom { font-size: 0.75rem; color: var(--text-muted); }

        .email-pill { display: inline-flex; align-items: center; gap: 5px; background: var(--surface); border: 1px solid var(--border); padding: 3px 10px; border-radius: 6px; font-size: 0.77rem; color: var(--text-muted); }

        .age-badge { display: inline-flex; align-items: center; justify-content: center; background: rgba(79,110,247,0.08); color: var(--accent); font-size: 0.78rem; font-weight: 600; padding: 3px 10px; border-radius: 6px; border: 1px solid rgba(79,110,247,0.15); }

        .filiere-badge { display: inline-flex; align-items: center; gap: 5px; padding: 3px 10px; border-radius: 6px; font-size: 0.75rem; font-weight: 500; }
        .filiere-info { background: rgba(34,197,94,0.08); color: #16a34a; border: 1px solid rgba(34,197,94,0.2); }
        .filiere-math { background: rgba(139,92,246,0.08); color: #7c3aed; border: 1px solid rgba(139,92,246,0.2); }
        .filiere-phys { background: rgba(249,115,22,0.08); color: #ea580c; border: 1px solid rgba(249,115,22,0.2); }
        .filiere-other { background: var(--surface); color: var(--text-muted); border: 1px solid var(--border); }

        .btn-action { width: 30px; height: 30px; border-radius: 7px; display: inline-flex; align-items: center; justify-content: center; text-decoration: none; font-size: 0.82rem; transition: all 0.2s; border: 1px solid var(--border); }
        .btn-edit { background: rgba(79,110,247,0.07); color: var(--accent); border-color: rgba(79,110,247,0.18); }
        .btn-edit:hover { background: var(--accent); color: #fff; border-color: var(--accent); }
        .btn-delete { background: rgba(242,75,75,0.07); color: var(--danger); border-color: rgba(242,75,75,0.18); }
        .btn-delete:hover { background: var(--danger); color: #fff; border-color: var(--danger); }

        .empty-state { text-align: center; padding: 60px 20px; }
        .empty-state i { font-size: 2.5rem; color: var(--border); margin-bottom: 12px; display: block; }
        .empty-state p { color: var(--text-muted); font-size: 0.875rem; margin: 0; }
    </style>
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon"><i class="bi bi-mortarboard-fill"></i></div>
        <h1>EduManager</h1>
        <p>Tableau de bord</p>
    </div>
    <nav class="sidebar-nav">
        <div class="nav-label">Menu principal</div>
        <a href="${pageContext.request.contextPath}/" class="nav-link-item active">
            <i class="bi bi-people-fill"></i> Étudiants
        </a>
        <a href="#" class="nav-link-item"><i class="bi bi-bar-chart-fill"></i> Statistiques</a>
        <a href="#" class="nav-link-item"><i class="bi bi-calendar3"></i> Planning</a>
        <div class="nav-label">Paramètres</div>
        <a href="#" class="nav-link-item"><i class="bi bi-gear-fill"></i> Configuration</a>
    </nav>
    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar">AD</div>
            <div>
                <div class="user-name">Administrateur</div>
                <div class="user-role">Accès complet</div>
            </div>
        </div>
    </div>
</aside>

<div class="main-content">
    <div class="topbar">
        <div>
            <div class="topbar-title">Gestion des Étudiants</div>
            <div class="topbar-sub">Vue d'ensemble de tous les étudiants inscrits</div>
        </div>
        <a href="${pageContext.request.contextPath}/?action=new" class="btn-add">
            <i class="bi bi-plus-lg"></i> Ajouter un étudiant
        </a>
    </div>

    <div class="page-body">
        <!-- STATS -->
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon blue"><i class="bi bi-people-fill"></i></div>
                    <div>
                        <div class="stat-value">${listStudents.size()}</div>
                        <div class="stat-label">Total étudiants</div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon green"><i class="bi bi-check-circle-fill"></i></div>
                    <div>
                        <div class="stat-value">${listStudents.size()}</div>
                        <div class="stat-label">Comptes actifs</div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-icon purple"><i class="bi bi-diagram-3-fill"></i></div>
                    <div>
                        <div class="stat-value">3</div>
                        <div class="stat-label">Filières</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- TABLE -->
        <div class="table-card">
            <div class="table-card-header">
                <div class="d-flex align-items-center gap-2">
                    <h2 class="table-card-title">Liste des étudiants</h2>
                    <span class="badge-count">${listStudents.size()} entrées</span>
                </div>
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" id="searchInput" placeholder="Rechercher..." oninput="filterTable()">
                </div>
            </div>

            <c:choose>
                <c:when test="${empty listStudents}">
                    <div class="empty-state">
                        <i class="bi bi-people"></i>
                        <p>Aucun étudiant enregistré pour le moment.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table students-table" id="studentsTable">
                        <thead>
                        <tr>
                            <th>#ID</th>
                            <th>Étudiant</th>
                            <th>Email</th>
                            <th>Âge</th>
                            <th>Filière</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="student" items="${listStudents}">
                            <tr>
                                <td><span class="student-id">#${student.id}</span></td>
                                <td>
                                    <div class="student-info">
                                        <div class="student-avatar">${student.nom.substring(0,1)}</div>
                                        <div>
                                            <div class="student-name">${student.nom}</div>
                                            <div class="student-prenom">${student.prenom}</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="email-pill"><i class="bi bi-envelope"></i> ${student.email}</span></td>
                                <td><span class="age-badge">${student.age} ans</span></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${student.filiere == 'Informatique'}">
                                            <span class="filiere-badge filiere-info"><i class="bi bi-cpu"></i> ${student.filiere}</span>
                                        </c:when>
                                        <c:when test="${student.filiere == 'Mathématiques'}">
                                            <span class="filiere-badge filiere-math"><i class="bi bi-calculator"></i> ${student.filiere}</span>
                                        </c:when>
                                        <c:when test="${student.filiere == 'Physique'}">
                                            <span class="filiere-badge filiere-phys"><i class="bi bi-lightning"></i> ${student.filiere}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="filiere-badge filiere-other"><i class="bi bi-book"></i> ${student.filiere}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/?action=edit&id=${student.id}"
                                           class="btn-action btn-edit" title="Modifier">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/?action=delete&id=${student.id}"
                                           class="btn-action btn-delete" title="Supprimer"
                                           onclick="return confirm('Supprimer cet étudiant ?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function filterTable() {
        const q = document.getElementById('searchInput').value.toLowerCase();
        document.querySelectorAll('#studentsTable tbody tr').forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
        });
    }
</script>
</body>
</html>
