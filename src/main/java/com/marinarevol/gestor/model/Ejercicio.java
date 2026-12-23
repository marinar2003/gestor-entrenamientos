package com.marinarevol.gestor.model;

import jakarta.persistence.*;
import org.hibernate.annotations.Nationalized;

@Entity
@Table(name = "ejercicios")
public class Ejercicio {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "profesor_id", nullable = false)
    private Profesor profesor;

    @Nationalized
    @Column(nullable = false, length = 100)
    private String nombre;

    @Nationalized
    @Column(length = 500)
    private String descripcion;

    @Nationalized
    @Column(name = "grupo_muscular", length = 50)
    private String grupoMuscular;

    @Nationalized
    @Column(name = "ruta_media", length = 255)
    private String rutaMedia;

    @Column(nullable = false)
    private boolean activo = true;

    protected Ejercicio() {
    }

    public Ejercicio(Profesor profesor, String nombre) {
        this.profesor = profesor;
        this.nombre = nombre;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    public String getRutaMedia() {
        return rutaMedia;
    }

    public void setRutaMedia(String rutaMedia) {
        this.rutaMedia = rutaMedia;
    }

    public String getGrupoMuscular() {
        return grupoMuscular;
    }

    public void setGrupoMuscular(String grupoMuscular) {
        this.grupoMuscular = grupoMuscular;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public Profesor getProfesor() {
        return profesor;
    }

    public void setProfesor(Profesor profesor) {
        this.profesor = profesor;
    }
}