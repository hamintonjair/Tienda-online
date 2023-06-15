   <body class="app sidebar-mini">
   <div id="divLoading" >
          <div>
            <img src="<?php echo base_url(); ?>assets/Template/Admin/images/loading.svg" alt="Loading">
          </div>
        </div>
    <!-- Navbar-->
    <?php 
        $this->load->model("ConfiguracionModel");
        $empresa = $this->ConfiguracionModel->getEmpresa();
        $N_empresa =  $empresa[0]->empresa;
    ; ?>
    <header class="app-header"><a class="app-header__logo" href="<?php echo base_url(); ?>dashboard"><?= $N_empresa; ?></a>
      <!-- Sidebar toggle button--><a class="app-sidebar__toggle" href="" data-toggle="sidebar" aria-label="Hide Sidebar"><i class="fad fa-bars"></i></a>

      <!-- Navbar Right Menu-->
      <ul class="app-nav">
          
        <!-- User Menu-->
        <li class="dropdown"><a class="app-nav__item" href="#" data-toggle="dropdown" aria-label="Open Profile Menu"><i class="fa fa-user fa-lg"></i></a>
          <ul class="dropdown-menu settings-menu dropdown-menu-right">
            
            <li><a class="dropdown-item"  href="<?php echo base_url(); ?>Usuarios/perfil "><i class="fa fa-user fa-lg"></i>Perfil</a></li>
            <?php  if(!empty($_SESSION['permisos'][10]->r)){ ?>
            <li><a class="dropdown-item"  href="<?php echo base_url(); ?>configuracion "><i class="fa fa-cog fa-lg"></i>Configuración</a></li>
            <?php  };?> 
            <?php  if(!empty($_SESSION['permisos'][10]->r)){ ?>
            <li><a class="dropdown-item"  href="https://drive.google.com/file/d/1FwZHLD5d_syfZfVhh8aw1y79W4Qabfft/view?usp=sharing" target="_blank" rel="noopener"><i class="fa fa-address-book" aria-hidden="true"></i>
Manual de usuario</a></li>
<li><a class="dropdown-item"  href="https://www.youtube.com/watch?v=29XFnOAO4Ao&list=PLHxr3bIkrNaIJ-FC0sNysDck2nSM8v7Vw&pp=gAQBiAQB" target="_blank" rel="noopener"><i class="fa fa-info-circle" aria-hidden="true"></i>
Ayuda</a></li>
           <?php  };?> 
            <li><a class="dropdown-item"  href="<?php echo base_url(); ?>login/logout"><i class="fa fa-sign-out fa-lg"></i>Cerrear sesión</a></li>
          </ul>
        </li>
      </ul>
    </header>
