<?php
class Commercial extends Employe{
    private $commission;
    
    public function calculerSalaire() {}
    public function getInfos() {
        echo "je m'appel.{$this->nom}";
    }
}