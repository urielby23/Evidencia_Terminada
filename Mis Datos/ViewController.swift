//
//  ViewController.swift
//  Mis Datos
//
//  Created by laclavees12345 on 19/02/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var txtEdad: UITextField!
    
    @IBOutlet weak var txtColor: UITextField!
    @IBOutlet weak var txtNombre: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnImprimir(_ sender: Any) {
        // Capturar los valores de los UITextField
        let nombre = txtNombre.text ?? ""
        let edad = txtEdad.text ?? ""
        let color = txtColor.text ?? ""
        
        // Crear el mensaje a mostrar
        let mensaje = "Nombre: \(nombre)\nEdad: \(edad)\nColor favorito: \(color)"
        
        // Crear la ventana emergente
        let alerta = UIAlertController(title: "Tus Datos", message: mensaje, preferredStyle: .alert)
        
        // Botón de aceptar
        alerta.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        
        // Mostrar la alerta
        self.present(alerta, animated: true, completion: nil)
    }
    
}

