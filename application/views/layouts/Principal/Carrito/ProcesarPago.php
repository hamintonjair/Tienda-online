<?php 


$this->load->model("ConfiguracionModel");
$empresa = $this->ConfiguracionModel->getEmpresa();
$idcliente_paypal =  $empresa[0]->idcliente_paypal;	
$Public_Key_mercadopago =  $empresa[0]->Public_Key_mercadopago;	
$Access_Token_mercadopago =  $empresa[0]->Access_Token_mercadopago;	
$N_empresa =  $empresa[0]->empresa;	
$costo_evio =  $empresa[0]->costo_evio;	
$costo_pso = $empresa[0]->costo_envioP;	
$subtotal = 0;
$total = 0;
$subtotalpeso = 0;
$totalpesos = 0;
$totalpagar = 0;
$costo_envio = number_format($costo_pso,0,"","");


// SDK de Mercado Pago
require 'vendor/autoload.php';
// Agrega credenciales
MercadoPago\SDK::setAccessToken("$Access_Token_mercadopago");

    // Crea un objeto de preferencia
$preference = new MercadoPago\Preference();

foreach ($_SESSION['arrCarrito'] as $producto) {
    $subtotal += ($producto['cantidad'] * $producto['USD']);
    $subtotalpeso += ($producto['cantidad'] * $producto['precio']);

    // Crea un ítem en la preferencia
    $item = new MercadoPago\Item();
    // $productos_mp = array();

    $item->id = $producto['idproducto'];
    $item->title =$producto['producto'];
    $item->quantity = $producto['cantidad'];
    $item->unit_price = $producto['precio'];
    $item->currency_id = "COP";
    $items[] = $item; 
  
    
    $totalpagar += ($producto['cantidad'] * $producto['precio']);
    //para varios productos
    // array_push($productos_mp, $item);
    //destruimos
    // unset($item);
}; 

    $totalpagar += $costo_envio;
    // Crea un ítem en la preferencia 
    $item_envio = new MercadoPago\Item();
 
    $item_envio->title = "Costo de envio";
    $item_envio->quantity = 1;
    $item_envio->unit_price = $costo_envio;
    $item_envio->currency_id = "COP";
    $items[] = $item_envio;
    $totalpagar += $item_envio->unit_price;
    $preference->items = $items; 

// $preference->items = $productos_mp;
    $preference->back_urls = array(
	     "success" =>  "http://localhost/Tienda-online/Tienda/ProcesarVenta_mercadoPago",
	     "failure" =>  "http://localhost/Tienda-online/Tienda/proceso_fallido",
    );
//$preference->auto_return = "approved";
//estado de la transaccion aprobado o cancelado 
$preference->binary_mode = true;

$preference->save();

$total += $subtotal + $costo_evio;
$totalpesos += $subtotalpeso + $costo_envio;
$titulo  = $this->Helpers->getInfoPage(PTERMINOS);

for ($p = 0; $p < count($titulo); $p++) { 
	
	$tituloTerminos = $titulo[$p]->titulo;	
	$infoTerminos  = $titulo[$p]->contenido;			
	
};	
if(empty($conten )){
		 $titu  =  "";
		 $conten  =  "";
};

?>
<!-- // SDK MercadoPago.js -->
<script src="https://sdk.mercadopago.com/js/v2"></script>

<script src="https://www.paypal.com/sdk/js?client-id=<?=$idcliente_paypal ?>&currency=<?= CURRENCY ?>
">
</script>
<script>
paypal.Buttons({
    createOrder: function(data, actions) {
        // Set up the transaction
        return actions.order.create({
            purchase_units: [{
                amount: {
                    value: <?= $total; ?>
                },
                description: "Compra de artículos en <?= $N_empresa ?> por <?= CURRENCY.$total ?> ",
            }]
        });
    },
    onApprove: function(data, actions) {
        return actions.order.capture().then(function(details) {
            let base_url = "<?= base_url(); ?>";
            let dir = document.querySelector("#txtDireccion").value;
            let ciudad = document.querySelector("#txtCiudad").value;
            let inttipopago = 1;
            let formData = new FormData();
            formData.append('direccion', dir);
            formData.append('ciudad', ciudad);
            formData.append('inttipopago', inttipopago);
            formData.append('datapay', JSON.stringify(details));

            $.ajax({
                type: 'POST',
                url: base_url + 'Tienda/procesarVenta',
                dataType: "json",
                data: formData,
                contentType: false,
                processData: false,
                async: false,
                success: function(data) {
                    if (data.status) {
                        MostrarAlertaAlert("Atención", data.msg, "success");
                        window.location = base_url + "Tienda/confirmarpedido";
                    } else {
                        MostrarAlertaAlert("", data.msg, "error");
                    }
                }
            })

        });
    }
}).render('#paypal-btn-container');
</script>
<!-- <script>
	 paypal.Buttons().render('#paypal-btn-container');
</script> -->
<!-- breadcrumb -->
<!-- Modal -->
<div class="modal fade" id="modalTermino" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"> <?= $tituloTerminos  ?></h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div class="page-content">
                    <?= $infoTerminos  ?>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalTerminos" tabindex="-1" aria-hidden="true">
    <br><br><br><br><br><br>
    <div class="modal-dialog modal-dialog-scrollable modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"> <?= $tituloTerminos  ?></h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div class="page-content">
                    <?= $infoTerminos  ?>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>
</div>
<hr>
<div class="container">
    <div class="bread-crumb flex-w p-l-25 p-r-15 p-t-30 p-lr-0-lg">
        <a href="<?= base_url() ?>" class="stext-109 cl8 hov-cl1 trans-04">
            Inicio
            <i class="fa fa-angle-right m-l-9 m-r-10" aria-hidden="true"></i>
        </a>
        <span class="stext-109 cl4">
            Carrito de compras
        </span>
    </div>
</div>
<br>
<div class="container">
    <div class="row">
        <div class="col-lg-10 col-xl-7 m-lr-auto m-b-50">
            <div class="bor10 p-lr-40 p-t-30 p-b-40 m-l-63 m-l-25 m-r--38 m-lr-0-xl">
                <div>
                    <?php 
						if(isset($_SESSION['login'])){
					?>
                    <div>
                        <label for="tipopago">Dirección de envío</label>
                        <div class="bor8 bg0 m-b-12">
                            <input id="txtDireccion" class="stext-111 cl8 plh3 size-111 p-lr-15" type="text"
                                name="state" placeholder="Dirección de envío">
                        </div>
                        <div class="bor8 bg0 m-b-22">
                            <input id="txtCiudad" class="stext-111 cl8 plh3 size-111 p-lr-15" type="text"
                                name="postcode" placeholder="Ciudad / Estado">
                        </div>
                    </div>
                    <?php }else{ ?>

                    <ul class="nav nav-tabs" id="myTab" role="tablist">
                        <li class="nav-item">
                            <a class="nav-link active" id="home-tab" data-toggle="tab" href="#login" role="tab"
                                aria-controls="home" aria-selected="true">Iniciar Sesión</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" id="profile-tab" data-toggle="tab" href="#registro" role="tab"
                                aria-controls="profile" aria-selected="false">Crear cuenta</a>
                        </li>
                    </ul>
                    <div class="tab-content" id="myTabContent">
                        <div class="tab-pane fade show active" id="login" role="tabpanel" aria-labelledby="home-tab">
                            <br>
                            <form id="formLogin">
                                <div class="form-group">
                                    <label for="txtEmail">Usuario</label>
                                    <input type="email" class="form-control" id="txtEmail" name="txtEmail">
                                </div>
                                <div class="form-group">
                                    <label for="txtPassword">Contraseña</label>
                                    <input type="password" class="form-control" id="txtPassword" name="txtPassword">
                                </div>
                                <button type="submit" class="btn btn-primary">Iniciar sesión</button>
                            </form>

                        </div>
                        <div class="tab-pane fade" id="registro" role="tabpanel" aria-labelledby="profile-tab">
                            <br>
                            <form id="formRegister">
                                <div class="row">
                                    <div class="col col-md-6 form-group">
                                        <label for="txtNombre">Nombres</label>
                                        <input type="text" class="form-control valid validText" id="txtNombre"
                                            name="txtNombre" required="">
                                    </div>
                                    <div class="col col-md-6 form-group">
                                        <label for="txtApellido">Apellidos</label>
                                        <input type="text" class="form-control valid validText" id="txtApellido"
                                            name="txtApellido" required="">
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col col-md-6 form-group">
                                        <label for="txtTelefono">Teléfono</label>
                                        <input type="text" class="form-control valid validNumber" id="txtTelefono"
                                            name="txtTelefono" required="" onkeypress="return controlTag(event);">
                                    </div>
                                    <div class="col col-md-6 form-group">
                                        <label for="txtEmailCliente">Email</label>
                                        <input type="email" class="form-control valid validEmail" id="txtEmailCliente"
                                            name="txtEmailCliente" required="">
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-primary">Regístrate</button>
                            </form>
                        </div>
                    </div>

                    <?php } ?>
                </div>
            </div>
        </div>

        <div class="col-sm-10 col-lg-7 col-xl-5 m-lr-auto m-b-50">
            <div class="bor10 p-lr-40 p-t-30 p-b-40 m-l-63 m-r-40 m-lr-0-xl p-lr-15-sm">
                <h4 class="mtext-109 cl2 p-b-30">
                    Resumen
                </h4>

                <div class="flex-w flex-t bor12 p-b-13">
                    <div class="size-208">
                        <span class="stext-110 cl2">
                            Subtotal:
                        </span>
                    </div>

                    <div class="size-209">
                        <span id="subTotalCompra" class="mtext-110 cl2">
                            <?= CURRENCY.formatMoney($subtotal) ?>
                        </span>
                    </div>

                    <div class="size-208">
                        <span class="stext-110 cl2">
                            Envío:
                        </span>
                    </div>

                    <div class="size-209">
                        <span class="mtext-110 cl2">
                            <?= CURRENCY.formatMoney(	$costo_evio) ?>
                        </span>
                    </div>
                </div>
                <div class="flex-w flex-t p-t-27 p-b-33">
                    <div class="size-208">
                        <span class="mtext-101 cl2">
                            Total:
                        </span>
                    </div>

                    <div class="size-209 p-t-1">
                        <span id="totalCompra" class="mtext-110 cl2">
                            <?= CURRENCY.formatMoney($total) ?>
                        </span>
                        <span id="totalCompra" class="mtext-110 cl2">
                            <?= SMONEY.formatMoney($totalpesos ) ?>
                        </span>
                    </div>
                </div>
                <?php 
	              if(isset($_SESSION['login'])){
                  ?>
                <div id="divMetodoPago" class="notblock">
                    <div id="divCondiciones">
                        <input type="checkbox" id="condiciones">
                        <label for="condiciones"> Aceptar </label>
                        <a href="#" data-toggle="modal" data-target="#modalTerminos"> Términos y Condiciones </a>
                    </div>
                    <div id="optMetodoPago" class="notblock">
                        <hr>
                        <h4 class="mtext-109 cl2 p-b-30">
                            Método de pago
                        </h4>
                        <div class="divmetodpago">
                            <div>
                                <label for="Mercado_pago">
                                    <input type="radio" id="MP" class="methodpago" name="payment-method" value="Mp">
                                    <img src="<?php echo base_url(); ?>assets/Template/Admin/images/mercado-pago.png"
                                        alt="Icono de Mercado pago" class="ml-space-sm" width="80" height="30">

                                </label>
                            </div>
                            <div>
                                <label for="paypal">
                                    <input type="radio" id="paypal" class="methodpago" name="payment-method" 
                                        value="Paypal">
                                    <img src="<?php echo base_url(); ?>assets/Template/Admin/images/Paypal.png"
                                        alt="Icono de PayPal" class="ml-space-sm" width="80" height="50">
                                </label>
                            </div>
                            <div>
                                <label for="contraentrega">
                                    <input type="radio" id="contraentrega" class="methodpago" name="payment-method"
                                        value="CT">
                                    <span>Contra Entrega</span>
                                </label>
                            </div>
                            <div id="divtipopago" class="notblock">
                                <label for="listtipopago">Tipo de pago</label>
                                <div class="rs1-select2 rs2-select2 bor8 bg0 m-b-12 m-t-9">
                                    <select id="listtipopago" class="js-select2" name="listtipopago">
                                        <?php 
											if(count($tipopago) > 0){ 
												foreach ($tipopago as $t) {
													if($t->idtipopago != 1){
										 ?>
                                        <option value="<?= $t->idtipopago ?>"><?= $t->tipopago ?></option>
                                        <?php
													}
												}
										 } ?>
                                    </select>
                                    <div class="dropDownSelect2"></div>
                                </div>
                                <br>
                                <button type="submit" id="btnComprar"
                                    class="flex-c-m stext-101 cl0 size-116 bg3 bor14 hov-btn3 p-lr-15 trans-04 pointer">Procesar
                                    pedido</button>
                            </div>
                            <div id="divpaypal" class="notblock">
                                <div>
                                    <p>Para completar la transacción, te enviaremos a los servidores seguros de PayPal.
                                    </p>
                                </div>
                                <br>
                                <div id="paypal-btn-container"></div>
                            </div>
                            <div id="divMP">
                                <div>
                                    <p>Para completar la transacción, te enviaremos a los servidores seguros de Mercado
                                        pago.
                                    </p>
                                </div>
                                <br>
                                <div id="mercadopago-btn-container"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <?php } ?>
            </div>
        </div>
    </div>
</div>

<!-- renderizamos el boton de mercado pago -->
<script>

const mp = new MercadoPago("<?=$Public_Key_mercadopago ?>");

const bricksBuilder = mp.bricks();
                     
mp.bricks().create("wallet", "mercadopago-btn-container", {
    initialization: {
        preferenceId: '<?php echo $preference->id; ?>',
    },
    callbacks: {
        onError: (error) => console.error(error),
        onReady: () => {}
    }
});
</script>

<style>
.upimg,
.notblock {
    display: none !important;
}
</style>
<script>
function MostrarAlertaAlert(title, text, icon) {
    Swal.fire({
        title,
        text,
        icon
    });

}
</script>
