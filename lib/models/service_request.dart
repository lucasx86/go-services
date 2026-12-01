/// Representa uma solicitação de serviço e seu estado atual.
class Request {
  final String professional, service, description, address, date;
  String status;
  Request(this.professional,this.service,this.description,this.address,this.date,{this.status='Pendente'});
}
