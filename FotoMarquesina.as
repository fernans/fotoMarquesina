package  {
	
	import flash.display.MovieClip;
	import flash.display.StageScaleMode;
	import flash.display.StageDisplayState;
	import flash.ui.Mouse;
	import flash.ui.Keyboard;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.events.KeyboardEvent;
	import flash.media.Camera;
	import flash.media.Video;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.geom.Matrix;
	import flash.geom.Rectangle;
	import flash.filesystem.*;
	import com.adobe.images.*;
	import flash.utils.ByteArray;
	import flash.xml.XMLDocument;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.xml.XMLNode;
	import flash.geom.Point;
	import flash.net.SharedObject;
	
	public class FotoMarquesina extends MovieClip {
		
		public const S_CARGANDO=1;
		public const S_SELECCION=2;
		public const S_FOTO=3;
		public const S_COMPO=4;
		public const S_CODIGO=5;
		public const S_RESET=6;
		
		public var loader:URLLoader;
		
		public var estado=S_CARGANDO;
		public var seleccionado=0;
		public var foto:Bitmap;
		public var compo:Bitmap;
		public var prefijo:String;
		public var codigo:String;
		
		public var so:SharedObject;
		public var numCodigo:Number;
		
		public function FotoMarquesina() {
			// constructor code
			stop();
			addEventListener(Event.ADDED_TO_STAGE, init);
			addEventListener(Event.REMOVED_FROM_STAGE, end);
			addEventListener(Event.ENTER_FRAME, entrarFrame);
			so = SharedObject.getLocal("userData");
			numCodigo=-1;
			if (so.data.number!=null) numCodigo=so.data.number;
		}
		
		public function end(e:Event) {
			//removeEventListener(Event.ADDED_TO_STAGE,init);
			//removeEventListener(Event.REMOVED_FROM_STAGE, end);
			//removeEventListener(Event.ENTER_FRAME, entrarFrame);
		}
		
		public function init(e:Event) {
			stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			stage.scaleMode = StageScaleMode.EXACT_FIT;
			stage.addEventListener(KeyboardEvent.KEY_DOWN, tecla);
			Mouse.hide();
			cambioEstado(S_CARGANDO);
		}
		
		public function botonSalir(e:Event) {
			// enviar tecla ESC
			var ke:KeyboardEvent = new KeyboardEvent(KeyboardEvent.KEY_DOWN,true,false,0,Keyboard.ESCAPE);
			dispatchEvent(ke);
		}
		
		public function botonVolver(e:Event) {
			
		}
		
		public function leerConfig(e:Event) {
			var xml:XMLDocument=new XMLDocument(loader.data);
			var item:XMLNode=xml.firstChild;
			while (item!=null) {
				if (item.localName=="prefijo") {
					if (item.attributes.valor!=null) prefijo=item.attributes.valor;
				}
				item=item.nextSibling;
			}
			trace("xml prefijo="+prefijo);
			estado=S_SELECCION;
		}
		
		public function entrarFrame(e:Event) {
			if (this.currentFrame!=estado) {
				salirEstado(this.currentFrame);
				gotoAndStop(estado);
				cambioEstado(estado);
			}
			
		}
		
		// SALIR
		public function salirEstado(est) {
			trace(":"+est);
			if (est==S_SELECCION) {
				b1.removeEventListener(MouseEvent.CLICK, seleccion);
				b2.removeEventListener(MouseEvent.CLICK, seleccion);
				b3.removeEventListener(MouseEvent.CLICK, seleccion);
				b4.removeEventListener(MouseEvent.CLICK, seleccion);
				b5.removeEventListener(MouseEvent.CLICK, seleccion);
				b6.removeEventListener(MouseEvent.CLICK, seleccion);
			} else if (est==S_FOTO) {
				bTomarFoto.removeEventListener(MouseEvent.CLICK, tomarFoto);
			} else if (est==S_COMPO) {
				bAceptar.removeEventListener(MouseEvent.CLICK, guardarFoto);
				bCancelar.removeEventListener(MouseEvent.CLICK, cancelarFoto);
			} else if (est==S_CODIGO) {
				bContinuar.removeEventListener(MouseEvent.CLICK, irAinicio);
			} else if (est==S_RESET) {
				bContinuar.removeEventListener(MouseEvent.CLICK, guardarCodigo);
			}
		}
		
		// ENTRAR
		public function cambioEstado(est) {
			trace(est);
			if (est==S_CARGANDO) {
				loader=new URLLoader();
				loader.addEventListener(Event.COMPLETE, leerConfig);
				loader.load(new URLRequest("marquesina.xml"));
			} else if (est==S_SELECCION) {
				bSalir.addEventListener(MouseEvent.CLICK, botonSalir);
				b1.addEventListener(MouseEvent.CLICK, seleccion);
				b2.addEventListener(MouseEvent.CLICK, seleccion);
				b3.addEventListener(MouseEvent.CLICK, seleccion);
				b4.addEventListener(MouseEvent.CLICK, seleccion);
				b5.addEventListener(MouseEvent.CLICK, seleccion);
				b6.addEventListener(MouseEvent.CLICK, seleccion);
			} else if (est==S_FOTO) {
				var cam:Camera=Camera.getCamera();
				cam.setMode(640,480,30,true);
				//var videoCamara:Video=new Video();
				videoCamara.attachCamera(cam);
				bTomarFoto.addEventListener(MouseEvent.CLICK, tomarFoto);
				bVolver.addEventListener(MouseEvent.CLICK, cancelarFoto);
			} else if (est==S_COMPO) {
				bAceptar.addEventListener(MouseEvent.CLICK, guardarFoto);
				bCancelar.addEventListener(MouseEvent.CLICK, cancelarFoto);
				trace("compo");
				contenido.gotoAndStop(seleccionado);
				contenido.dummy.addChild(foto);
				if (contenido.dummy2!=null) contenido.dummy2.addChild(new Bitmap(foto.bitmapData));
				if (contenido.dummy3!=null) contenido.dummy3.addChild(new Bitmap(foto.bitmapData));
			} else if (est==S_CODIGO) {
				textCodigo.text=codigo;
				bContinuar.addEventListener(MouseEvent.CLICK, irAinicio);
			} else if (est==S_RESET) {
				textNumber.text=numCodigo.toString();
				bContinuar.addEventListener(MouseEvent.CLICK, guardarCodigo);
			}
		}
		
		// funciones de cada estado
		
		public function seleccion(e:MouseEvent) {
			
			if (e.target.name=="b1") seleccionado=1;
			else if (e.target.name=="b2") seleccionado=2;
			else if (e.target.name=="b3") seleccionado=3;
			else if (e.target.name=="b4") seleccionado=4;
			else if (e.target.name=="b5") seleccionado=5;
			else if (e.target.name=="b6") seleccionado=6;
			trace(e.target.name+" => "+seleccionado);
			estado=S_FOTO;
		}
		
		
		public function tomarFoto(e:MouseEvent) {
			var temp:BitmapData = new BitmapData(640,480,false,0x000000);
			var m:Matrix = new Matrix();
			m.scale(-4,4);
			m.translate(640,0);
			temp.draw(videoCamara,m);
			foto = new Bitmap(temp,"auto",true);
			trace("foto tomada");
			estado=S_COMPO;
		}
		
		
		public function cancelarFoto(Event) {
			estado=S_SELECCION;
		}
		
		public function guardarFoto(Event) {
			trace("guardando foto...");
				var bitmapData:BitmapData = new BitmapData(1024,600);//contenido.width, contenido.height); 
				// var m:Matrix = new Matrix(); m.scale(2,2); // por si queremos hacerlo mas grande
				bitmapData.draw(contenido);
				
				// encode image to ByteArray 
				var byteArray:ByteArray; 
				var jpgEncoder:JPGEncoder = new JPGEncoder(80); 
				byteArray = jpgEncoder.encode(bitmapData); 

				// calcular codigo
				var d:Date = new Date();
				codigo=zeroPad(d.fullYear,4)+zeroPad(d.month+1,2)+zeroPad(d.date,2)+"_"+zeroPad(d.hours,2)+zeroPad(d.minutes,2)+zeroPad(d.seconds,2);
				codigo=prefijo+"_"+codigo;
				
				numCodigo=numCodigo+1;
				so.data.number=numCodigo;
				so.flush();
				codigo=prefijo+zeroPad(numCodigo,4);
				
				
				// guardar el archivo (byteCode)
                var file:File = File.documentsDirectory; //File.desktopDirectory; // File.documentsDirectory; 
                file= file.resolvePath(codigo+".jpg");  
                var fileStream:FileStream = new FileStream();  
                fileStream.openAsync(file, FileMode.WRITE);  
				fileStream.writeBytes(byteArray,0,byteArray.length);
                fileStream.close();  
				
			estado=S_CODIGO;
		}
		
		public function irAinicio(e:Event=null) {
			estado=S_SELECCION;
		}
		
		public function zeroPad(number:int, width:int):String {
		   var ret:String = ""+number;
		   while( ret.length < width )
			   ret="0" + ret;
		   return ret;
		}

		public function tecla(e:KeyboardEvent) {
			trace("tecla: "+e.keyCode);
			if (e.keyCode==Keyboard.R && e.altKey && e.ctrlKey) {
				trace("reset");
				numCodigo=-1;
				so.data.number=numCodigo;
				so.flush();
			}
			if (e.keyCode==Keyboard.Q && e.altKey && e.ctrlKey) {
				estado=S_RESET;
			}
		}
		
		public function guardarCodigo(e:Event=null) {
			numCodigo=Number(textNumber.text);
			if (isNaN(numCodigo)) numCodigo=0;
			numCodigo--;
			so.data.number=(numCodigo);
			so.flush();
			irAinicio();
		}
		
	}
	
}
