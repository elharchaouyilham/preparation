<?php
class Admin extends  Utilisateur
{
    private $nom;
    private $email;
    private static  $compteur = 0;
    public function __construct($nom, $email)
    {
        self::$compteur;
        $this->nom = $nom;
        $this->email = $email;
    }
    public function getNom()
    {
        return  $this->nom;
    }
    public function getEmail()
    {
        return  $this->email;
    }
    public function getTotalUtilisateurs()
    {
        return self::$compteur++;
    }
}
