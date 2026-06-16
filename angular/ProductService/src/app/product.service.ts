import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Product } from './product';
import { environment } from '../environments/environment';

@Injectable({
  providedIn: 'root'
})
export class ProductService {
  private apiUrl = environment.apiUrl;

  dlteProduct(pid: number) {
    throw new Error('Method not implemented.');
  }

  constructor(private http:HttpClient) { }


  public getAllProducts(){
    return this.http.get(`${this.apiUrl}/Product`);
  }
  public saveProduct(prod: Product){
    return this.http.post(`${this.apiUrl}/save`, prod);
  }
  public delteProduct(pid: number){
    return this.http.delete(`${this.apiUrl}/delete/`+ pid);
  }
}
