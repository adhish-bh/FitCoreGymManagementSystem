package com.fitcore.dsa;

import java.util.List;

import com.fitcore.model.EquipmentModel;
import com.fitcore.model.MerchandiseModel;
import com.fitcore.model.StaffModel;
import com.fitcore.model.UserModel;

public class DSAAlgorithms {

    public static void sortUsersByName(List<UserModel> users) {
        for (int i = 0; i < users.size() - 1; i++) {
            for (int j = 0; j < users.size() - i - 1; j++) {
                String nameOne = getSafe(users.get(j).getFullName());
                String nameTwo = getSafe(users.get(j + 1).getFullName());

                if (nameOne.compareToIgnoreCase(nameTwo) > 0) {
                    UserModel temp = users.get(j);
                    users.set(j, users.get(j + 1));
                    users.set(j + 1, temp);
                }
            }
        }
    }

    public static void sortUsersByEmail(List<UserModel> users) {
        for (int i = 0; i < users.size() - 1; i++) {
            for (int j = 0; j < users.size() - i - 1; j++) {
                String emailOne = getSafe(users.get(j).getEmail());
                String emailTwo = getSafe(users.get(j + 1).getEmail());

                if (emailOne.compareToIgnoreCase(emailTwo) > 0) {
                    UserModel temp = users.get(j);
                    users.set(j, users.get(j + 1));
                    users.set(j + 1, temp);
                }
            }
        }
    }

    public static UserModel binarySearchUserByEmail(List<UserModel> users, String email) {
        if (email == null) {
            return null;
        }

        String searchEmail = email.trim().toLowerCase();

        int low = 0;
        int high = users.size() - 1;

        while (low <= high) {
            int middle = (low + high) / 2;
            String middleEmail = getSafe(users.get(middle).getEmail()).toLowerCase();

            int comparison = middleEmail.compareTo(searchEmail);

            if (comparison == 0) {
                return users.get(middle);
            } else if (comparison < 0) {
                low = middle + 1;
            } else {
                high = middle - 1;
            }
        }

        return null;
    }

    public static void sortStaffBySalary(List<StaffModel> staffList) {
        for (int i = 0; i < staffList.size() - 1; i++) {
            int minimumIndex = i;

            for (int j = i + 1; j < staffList.size(); j++) {
                if (staffList.get(j).getSalary() < staffList.get(minimumIndex).getSalary()) {
                    minimumIndex = j;
                }
            }

            StaffModel temp = staffList.get(i);
            staffList.set(i, staffList.get(minimumIndex));
            staffList.set(minimumIndex, temp);
        }
    }

    public static void sortEquipmentByQuantity(List<EquipmentModel> equipmentList) {
        for (int i = 1; i < equipmentList.size(); i++) {
            EquipmentModel key = equipmentList.get(i);
            int j = i - 1;

            while (j >= 0 && equipmentList.get(j).getQuantity() > key.getQuantity()) {
                equipmentList.set(j + 1, equipmentList.get(j));
                j--;
            }

            equipmentList.set(j + 1, key);
        }
    }

    public static void sortMerchandiseByPrice(List<MerchandiseModel> merchandiseList) {
        for (int i = 1; i < merchandiseList.size(); i++) {
            MerchandiseModel key = merchandiseList.get(i);
            int j = i - 1;

            while (j >= 0 && merchandiseList.get(j).getPrice() > key.getPrice()) {
                merchandiseList.set(j + 1, merchandiseList.get(j));
                j--;
            }

            merchandiseList.set(j + 1, key);
        }
    }

    private static String getSafe(String value) {
        if (value == null) {
            return "";
        }

        return value.trim();
    }
}