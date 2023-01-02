<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Nosotros extends CI_Controller {

	function __construct(){
        parent:: __construct();
        session_start();
        $this->load->model("TcategoriaModel"); 
        $this->load->model("Helpers"); 

        $this->Helpers->getPermisos(MDPAGINAS);
    }
     //acerca de
    public function Acerca()
    {	
        $footer = $this->TcategoriaModel->getCategoriasT(CAT_FOOTER);
        $catFotter = $this->Helpers->getCatFooter();
        $pageContent = $this->Helpers->getPageRout('nosotros');

        if(empty($pageContent)){

            echo '<script>window.location.href="http://localhost/Tienda-online"</script>';				

        }else{
            $nosotros['nosotros'] =  $pageContent ;

            $this->load->view('layouts/Principal/header');
            $this->load->view('layouts/Principal/Carrito/modalCarrito');	
            $this->load->view('layouts/Principal/Nosotros/nosotros', $nosotros);
            $this->load->view('layouts/Principal/footer',compact('catFotter','footer'));	
        }	
    }	
}
