package com.example.bokningssystem.entities;

import com.example.bokningssystem.exceptions.InvalidTimeZoneException;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import org.jspecify.annotations.NonNull;

import java.time.ZoneId;
import java.util.LinkedHashSet;
import java.util.Objects;
import java.util.Set;

@Entity
@Table(name = "houses")
public class House {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @Size(max = 45)
    @NotNull
    @Column(name = "name", nullable = false, length = 45)
    private String name;

    @Size(max = 45)
    @NotNull
    @Column(name = "street", nullable = false, length = 45)
    private String street;

    @Size(max = 10)
    @NotNull
    @Column(name = "street_number", nullable = false, length = 10)
    private String streetNumber;

    @Size(max = 10)
    @NotNull
    @Column(name = "zipcode", nullable = false, length = 10)
    private String zipcode;

    @Size(max = 45)
    @NotNull
    @Column(name = "city", nullable = false, length = 45)
    private String city;

    @Size(max = 45)
    @Column(name = "state", nullable = true, length = 45)
    private String state;

    @Size(max = 45)
    @NotNull
    @Column(name = "country", nullable = false, length = 45)
    private String country;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "organization_id", nullable = false)
    private Organization organization;

    @Size(max = 64)
    @NotNull
    @Column(name = "time_zone", nullable = false, length = 64)
    private String timeZone;

    @OneToMany(mappedBy = "house")
    private Set<Room> rooms = new LinkedHashSet<>();
    @NonNull
    @ManyToMany
    @JoinTable(name = "houseowners", joinColumns = {@JoinColumn(name = "house_id")}, inverseJoinColumns = {@JoinColumn(name = "user_id")})
    private Set<User> owners = new LinkedHashSet<>();


    public House() {
    }

    public House(String name, String street, String streetNumber, String zipcode, String city, String state, String country, Organization organization, String timeZone) {
        this.name = name;
        this.street = street;
        this.streetNumber = streetNumber;
        this.zipcode = zipcode;
        this.city = city;
        this.state = state;
        this.country = country;
        this.organization = organization;
        this.timeZone = timeZone;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getStreet() {
        return street;
    }

    public void setStreet(String street) {
        this.street = street;
    }

    public String getStreetNumber() {
        return streetNumber;
    }

    public void setStreetNumber(String streetNumber) {
        this.streetNumber = streetNumber;
    }

    public String getZipcode() {
        return zipcode;
    }

    public void setZipcode(String zipcode) {
        this.zipcode = zipcode;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }

    public Organization getOrganization() {
        return organization;
    }

    public void setOrganization(Organization organization) {
        this.organization = organization;
    }

    public String getTimeZone() {
        return timeZone;
    }

    public ZoneId getActualTimeZone() {return ZoneId.of(timeZone);}

    public void setTimeZone(String timeZone) {
        try {
            ZoneId testTimeZone = ZoneId.of(timeZone);
        } catch (Exception e) {
            throw new InvalidTimeZoneException(timeZone + " är inte en giltig tidszon.");
        }
        this.timeZone = timeZone;
    }

    public Set<Room> getRooms() {
        return rooms;
    }

    public void setRooms(Set<Room> rooms) {
        this.rooms = rooms;
    }

    @NonNull
    public Set<User> getOwners() {
        return owners;
    }

    public void setOwners(@NonNull Set<User> owners) {
        this.owners = owners;
    }

    @Override
    public boolean equals(Object o) {
        if (o == null || getClass() != o.getClass()) return false;
        House house = (House) o;
        return Objects.equals(getId(), house.getId());
    }

    @Override
    public int hashCode() {
        return Objects.hashCode(getId());
    }
}