package com.marinarevol.gestor.model;

import jakarta.persistence.*;
import org.hibernate.annotations.Nationalized;

@Entity
@Table(name = "profesores")
public class Profesor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "usuario_id", nullable = false, unique = true)
    private Usuario usuario;

    @Nationalized
    @Column(nullable = false, length = 80)
    private String nombre;

    @Nationalized
    @Column(nullable = false, length = 80)
    private String apellido;

    @Nationalized
    @Column(length = 30)
    private String telefono;

    @Column(name = "limite_alumnos", nullable = false)
    private int limiteAlumnos = 20;

    protected Profesor() {
    }

    public Profesor(Usuario usuario, String nombre, String apellido) {
        this.usuario = usuario;
        this.nombre = nombre;
        this.apellido = apellido;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public int getLimiteAlumnos() {
        return limiteAlumnos;
    }

    public void setLimiteAlumnos(int limiteAlumnos) {
        this.limiteAlumnos = limiteAlumnos;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
}