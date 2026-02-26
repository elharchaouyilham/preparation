<?php
abstract class Employe
{

    protected $salaire;
    protected $nom;
    public function __construct($nom,$salaire)
    {
        $this->nom = $nom;
        $this->salaire = $salaire;
    }
    public function getNom()
    {
        return $this->nom;
    }
    public function getSalaire(){
        
    }

    public function calculerSalaire() {}
    public function getInfos() {}
}
