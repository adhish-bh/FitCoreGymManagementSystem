package com.fitcore.dsa;

import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;
import java.util.Queue;
import java.util.Stack;

public class DSAStore {

    private static Queue<String> membershipQueue = new LinkedList<String>();
    private static Stack<String> adminActionStack = new Stack<String>();

    public static synchronized void addMembershipRequest(String request) {
        membershipQueue.add(request);
    }

    public static synchronized String processMembershipRequest() {
        if (membershipQueue.isEmpty()) {
            return null;
        }

        String processedRequest = membershipQueue.poll();
        adminActionStack.push("Processed membership request: " + processedRequest);
        return processedRequest;
    }

    public static synchronized List<String> getMembershipQueueItems() {
        return new ArrayList<String>(membershipQueue);
    }

    public static synchronized void pushAdminAction(String action) {
        adminActionStack.push(action);
    }

    public static synchronized String popAdminAction() {
        if (adminActionStack.isEmpty()) {
            return null;
        }

        return adminActionStack.pop();
    }

    public static synchronized List<String> getAdminActionStackItems() {
        List<String> items = new ArrayList<String>();

        for (int i = adminActionStack.size() - 1; i >= 0; i--) {
            items.add(adminActionStack.get(i));
        }

        return items;
    }
}