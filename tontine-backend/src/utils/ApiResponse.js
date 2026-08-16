/**
 * Enveloppe standard pour toutes les réponses réussies de l'API.
 */
export class ApiResponse {
  constructor(statusCode, data = null, message = 'Succès') {
    this.success = statusCode < 400;
    this.statusCode = statusCode;
    this.message = message;
    this.data = data;
  }

  send(res) {
    return res.status(this.statusCode).json(this);
  }
}
