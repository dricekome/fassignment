// app/javascript/controllers/geotest_controller.js

import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["latInput", "lngInput"];

  connect() {
    navigator.geolocation.getCurrentPosition((position) => {
      this.latInputTarget.value = position.coords.latitude;
      this.lngInputTarget.value = position.coords.longitude;
    });
  }
}
