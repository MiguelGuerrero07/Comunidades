({
    init: function (component) {
        var pageReference = component.get("v.pageReference");
        var rId = pageReference.state.c__crecordId;
        component.set("v.crecordId", rId);
        component.set("v.quoteId",pageReference.state.c__quoteId);
        component.set("v.status",pageReference.state.c__status);
    },
    navigateQuote : function(component) {
     
        var isComunity=event.getParam('isComunity');
        if(isComunity) {
            var workspaceAPI = component.find("navService");
            console.log('url origen '+ window.location.origin);
            var quoteId = event.getParam('idQuote');
            var quoteParam = quoteId && quoteId !== "null" ? "&c__quoteId=" + quoteId : "";
            var urlEvent = $A.get("e.force:navigateToURL");
            urlEvent.setParams({
                "url":  window.location.origin + '/dealers/s/ccp-modeladorsubtab-cmp?c__crecordId='  + event.getParam('idRecord') + quoteParam + '&c__status=edit'
            }
                              );   // Pass your community URL
            urlEvent.fire();
            component.set("v.showSpin",false);
        } else {
            var workspaceAPI = component.find("workspace");
           
            workspaceAPI.getEnclosingTabId().then(function(tabId) {
                workspaceAPI.closeTab({
                    tabId: tabId
                });
                workspaceAPI.openSubtab({
                    pageReference: {
                        "type": "standard__component",
                        "attributes": {
                            "componentName": "c__ccp_modeladorSubTab_cmp"
                        },
                        "state": {
                            c__crecordId: event.getParam('idRecord'),
                            c__quoteId: event.getParam('idQuote'),
                            c__status : 'edit'
                        }
                    },
                    focus: true
                }).then(function(subtabId){
                    workspaceAPI.setTabLabel({
                        tabId: subtabId,
                        label: "Acuerdo de venta"
                    });
                    workspaceAPI.setTabIcon({
                        tabId: subtabId,
                        icon: "standard:service_contract",
                        iconAlt: "Acuerdo de Venta"
                    });
                    component.set("v.showSpin",false);
                }).catch(function(error) {
                    component.set("v.showSpin",false);
                    console.log(error);
                });
            }).catch(function(error) {
                console.log(error);
            });
        }
    }
})