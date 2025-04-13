import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["latitude", "longitude", "latInput", "lngInput"]

  getLocation() {
    navigator.geolocation.getCurrentPosition((position) => {
      const lat = position.coords.latitude;
      const lng = position.coords.longitude;

      this.latitudeTarget.textContent = lat
      this.longitudeTarget.textContent = lng

      this.latInputTarget.value = lat
      this.lngInputTarget.value = lng
    });
  }
}



