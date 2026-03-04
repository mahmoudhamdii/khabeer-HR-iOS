//
//  AttendanceViewControllerExtensions.swift
//  PrimeCareHR
//
//  Created by Mohamed Elmaazy on 04/01/2023.
//

import Foundation
import CoreLocation
import UIKit

extension AttendanceViewController: CLLocationManagerDelegate {
    
    func getLocation() {
        if CLLocationManager.locationServicesEnabled() {
            if #available(iOS 14.0, *) {
                switch locationManager.authorizationStatus {
                case .notDetermined:
                    self.locationManager.requestAlwaysAuthorization()
                    self.locationManager.requestWhenInUseAuthorization()
                    self.locationManager.delegate = self
                    self.locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
                    self.locationManager.startUpdatingLocation()
                    break
                case .authorizedAlways, .authorizedWhenInUse:
                    self.locationManager.delegate = self
                    self.locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
                    self.locationManager.startUpdatingLocation()
                    break
                case .restricted, .denied:
                    OPEN_HINT_POPUP(container: self, message: "openLocation".localize) {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            if UIApplication.shared.canOpenURL(url) {
                                UIApplication.shared.open(url, options: [:], completionHandler: nil)
                            }
                        }
                    }
                    break
                default:
                    OPEN_HINT_POPUP(container: self, message: "openLocation".localize) {
                        UIApplication.shared.open(URL(string: "App-prefs:LOCATION_SERVICES")!)
                    }
                    break
                }
            } else {
                // Fallback on earlier versions
            }
        } else {
            OPEN_HINT_POPUP(container: self, message: "openLocation".localize) {
                UIApplication.shared.open(URL(string: "App-prefs:LOCATION_SERVICES")!)
            }
            
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let locValue: CLLocationCoordinate2D = manager.location?.coordinate else { return }
        print("locations = \(locValue.latitude) \(locValue.longitude)")
        lat = locValue.latitude
        lng = locValue.longitude
        print("attened: \(attendCalled)")
        if !attendCalled {
            attendCalled = true
            showIndicator()
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                self.showIndicator(false)
                self.checkBranchType()
            }
        }
        #if DEBUG
        let userLocation = CLLocation(latitude: lat, longitude: lng)
        let branchLocation = CLLocation(latitude: Double(selectedBranch?.PLACE_LATITUDE?.trimmed ?? "0") ?? 0, longitude: Double(selectedBranch?.PLACE_LONGITUDE?.trimmed ?? "0") ?? 0)
        let distanceInMeters = userLocation.distance(from: branchLocation)
        labelTime.text = "\(distanceInMeters)"
        #endif
    }
}

