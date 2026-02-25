<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${student != null ? 'Modifier' : 'Ajouter'} un étudiant</title>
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
        .topbar { background: var(--card); border-bottom: 1px solid var(--border); padding: 16px 30px; display: flex; align-items: center; gap: 14px; position: sticky; top: 0; z-index: 50; }
        .btn-back { width: 34px; height: 34px; border-radius: 8px; background: var(--surface); border: 1px solid var(--border); display: flex; align-items: center; justify-content: center; color: var(--text-muted); text-decoration: none; transition: all 0.2s; }
        .btn-back:hover { background: var(--border); color: var(--primary); }
        .topbar-title { font-family: 'Syne', sans-serif; font-size: 1.15rem; font-weight: 700; margin: 0; }
        .topbar-sub { font-size: 0.77rem; color: var(--text-muted); margin: 2px 0 0; }
        .page-body { padding: 36px 30px; display: flex; justify-content: center; }

        .form-card { background: var(--card); border-radius: 18px; border: 1px solid var(--border); width: 100%; max-width: 600px; overflow: hidden; }
        .form-card-header { padding: 26px 30px 22px; border-bottom: 1px solid var(--border); }
        .form-icon-wrap { width: 50px; height: 50px; border-radius: 13px; display: flex; align-items: center; justify-content: center; font-size: 1.35rem; margin-bottom: 13px; }
        .form-icon-wrap.add { background: rgba(79,110,247,0.1); color: var(--accent); }
        .form-icon-wrap.edit { background: rgba(249,115,22,0.1); color: #F97316; }
        .form-card-title { font-family: 'Syne', sans-serif; font-size: 1.15rem; font-weight: 700; margin: 0 0 4px; }
        .form-card-sub { font-size: 0.81rem; color: var(--text-muted); margin: 0; }
        .edit-badge { display: inline-flex; align-items: center; gap: 6px; background: rgba(249,115,22,0.08); border: 1px solid rgba(249,115,22,0.2); color: #F97316; font-size: 0.74rem; font-weight: 600; padding: 4px 10px; border-radius: 20px; margin-top: 8px; }

        .form-body { padding: 26px 30px; }
        .field-label { font-size: 0.79rem; font-weight: 600; color: var(--primary); margin-bottom: 7px; display: block; }
        .field-wrap { position: relative; }
        .field-wrap i { position: absolute; left: 13px; top: 50%; transform: translateY(-50%); color: var(--text-muted); font-size: 0.92rem; pointer-events: none; }
        .field-input { width: 100%; padding: 11px 13px 11px 38px; border: 1.5px solid var(--border); border-radius: 10px; font-size: 0.865rem; font-family: 'DM Sans', sans-serif; color: var(--primary); background: var(--surface); outline: none; transition: all 0.2s; }
        .field-input:focus { border-color: var(--accent); background: #fff; box-shadow: 0 0 0 3px rgba(79,110,247,0.1); }
        .field-input::placeholder { color: var(--text-muted); }

        select.field-input { cursor: pointer; }

        .form-footer { padding: 0 30px 26px; display: flex; gap: 10px; }
        .btn-submit { flex: 1; background: var(--accent); color: #fff; border: none; padding: 12px; border-radius: 10px; font-size: 0.875rem; font-weight: 600; font-family: 'DM Sans', sans-serif; cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; gap: 8px; box-shadow: 0 4px 12px rgba(79,110,247,0.3); }
        .btn-submit:hover { background: #3d5ae6; transform: translateY(-1px); box-shadow: 0 6px 18px rgba(79,110,247,0.4); }
        .btn-cancel { padding: 12px 20px; border-radius: 10px; border: 1.5px solid var(--border); background: transparent; color: var(--text-muted); font-size: 0.875rem; font-family: 'DM Sans', sans-serif; cursor: pointer; transition: all 0.2s; text-decoration: none; display: flex; align-items: center; gap: 7px; }
        .btn-cancel:hover { border-color: var(--primary); color: var(--primary); }

        .section-divider { font-size: 0.72rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.8px; color: var(--text-muted); margin: 20px 0 14px; display: flex; align-items: center; gap: 10px; }
        .section-divider::after { content: ''; flex: 1; height: 1px; background: var(--border); }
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
        <a href="${pageContext.request.contextPath}/" class="btn-back"><i class="bi bi-arrow-left"></i></a>
        <div>
            <div class="topbar-title">
                <c:choose>
                    <c:when test="${student != null}">Modifier l'étudiant</c:when>
                    <c:otherwise>Nouvel étudiant</c:otherwise>
                </c:choose>
            </div>
            <div class="topbar-sub">Remplissez les informations ci-dessous</div>
        </div>
    </div>

    <div class="page-body">
        <div class="form-card">
            <div class="form-card-header">
                <c:choose>
                    <c:when test="${student != null}">
                        <div class="form-icon-wrap edit"><i class="bi bi-pencil-square"></i></div>
                        <h2 class="form-card-title">Modifier l'étudiant</h2>
                        <p class="form-card-sub">Mettez à jour les informations de l'étudiant</p>
                        <div class="edit-badge"><i class="bi bi-person-fill"></i> ID #${student.id} — ${student.prenom} ${student.nom}</div>
                    </c:when>
                    <c:otherwise>
                        <div class="form-icon-wrap add"><i class="bi bi-person-plus-fill"></i></div>
                        <h2 class="form-card-title">Ajouter un étudiant</h2>
                        <p class="form-card-sub">Renseignez les informations du nouvel étudiant</p>
                    </c:otherwise>
                </c:choose>
            </div>

            <form action="${pageContext.request.contextPath}/?action=${student != null ? 'update' : 'insert'}" method="post">
                <c:if test="${student != null}">
                    <input type="hidden" name="id" value="${student.id}" />
                </c:if>

                <div class="form-body">
                    <!-- Identité -->
                    <div class="section-divider">Identité</div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="field-label">Nom</label>
                            <div class="field-wrap">
                                <i class="bi bi-person"></i>
                                <input type="text" name="nom" class="field-input"
                                       placeholder="Ex : Diallo"
                                       value="${student.nom}" required />
                            </div>
                        </div>
                        <div class="col-6">
                            <label class="field-label">Prénom</label>
                            <div class="field-wrap">
                                <i class="bi bi-person"></i>
                                <input type="text" name="prenom" class="field-input"
                                       placeholder="Ex : Mamadou"
                                       value="${student.prenom}" required />
                            </div>
                        </div>
                    </div>

                    <!-- Contact & Infos -->
                    <div class="section-divider">Contact & Informations</div>
                    <div class="mb-3">
                        <label class="field-label">Adresse email</label>
                        <div class="field-wrap">
                            <i class="bi bi-envelope"></i>
                            <input type="email" name="email" class="field-input"
                                   placeholder="Ex : mamadou@mail.com"
                                   value="${student.email}" required />
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-5">
                            <label class="field-label">Âge</label>
                            <div class="field-wrap">
                                <i class="bi bi-calendar3"></i>
                                <input type="number" name="age" class="field-input"
                                       placeholder="Ex : 21" min="1" max="119"
                                       value="${student.age}" required />
                            </div>
                        </div>
                        <div class="col-7">
                            <label class="field-label">Filière</label>
                            <div class="field-wrap">
                                <i class="bi bi-diagram-3"></i>
                                <select name="filiere" class="field-input" required>
                                    <option value="" disabled ${student == null ? 'selected' : ''}>Choisir une filière</option>
                                    <option value="Informatique"   ${student.filiere == 'Informatique'   ? 'selected' : ''}>Informatique</option>
                                    <option value="Mathématiques"  ${student.filiere == 'Mathématiques'  ? 'selected' : ''}>Mathématiques</option>
                                    <option value="Physique"       ${student.filiere == 'Physique'       ? 'selected' : ''}>Physique</option>
                                    <option value="Chimie"         ${student.filiere == 'Chimie'         ? 'selected' : ''}>Chimie</option>
                                    <option value="Biologie"       ${student.filiere == 'Biologie'       ? 'selected' : ''}>Biologie</option>
                                    <option value="Économie"       ${student.filiere == 'Économie'       ? 'selected' : ''}>Économie</option>
                                    <option value="Droit"          ${student.filiere == 'Droit'          ? 'selected' : ''}>Droit</option>
                                    <option value="Autre"          ${student.filiere == 'Autre'          ? 'selected' : ''}>Autre</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="form-footer">
                    <a href="${pageContext.request.contextPath}/" class="btn-cancel">
                        <i class="bi bi-x"></i> Annuler
                    </a>
                    <button type="submit" class="btn-submit">
                        <i class="bi bi-check-lg"></i>
                        <c:choose>
                            <c:when test="${student != null}">Enregistrer les modifications</c:when>
                            <c:otherwise>Ajouter l'étudiant</c:otherwise>
                        </c:choose>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
