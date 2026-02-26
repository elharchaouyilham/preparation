<?php
class Chat extends Animal
{
    public function faireBruit() {
        echo "je miaule";
    }

    public function sePresenter() {
        echo "je m'appele.{$this->nom}";
    }
}
