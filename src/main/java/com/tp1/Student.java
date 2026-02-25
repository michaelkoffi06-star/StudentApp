package com.tp1.model;

public class Student {

    private int id;
    private String nom;
    private String prenom;
    private String email;
    private int age;
    private String filiere;

    public Student() {}

    public Student(String nom, String prenom, String email, int age, String filiere) {
        this.nom = nom;
        this.prenom = prenom;
        this.email = email;
        this.age = age;
        this.filiere = filiere;
    }

    public Student(int id, String nom, String prenom, String email, int age, String filiere) {
        this.id = id;
        this.nom = nom;
        this.prenom = prenom;
        this.email = email;
        this.age = age;
        this.filiere = filiere;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public String getFiliere() { return filiere; }
    public void setFiliere(String filiere) { this.filiere = filiere; }
}