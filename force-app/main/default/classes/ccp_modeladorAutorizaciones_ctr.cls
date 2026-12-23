/**
 * @description       : 
 * @author            : estefania.jaramillo@globant.com
 * @group             : 
 * @last modified on  : 12-23-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public without sharing class ccp_modeladorAutorizaciones_ctr {

    public Id idAcuerdo {get; set;}
	public Id idOpportunity {get; set;}
	public Boolean isCotizacion {get; set;}
	public String statusAcuerdo {get; set;}
	public String tipoConfiguradorOferta {get; set;}
	public String attuid {get; set;}
	public Integer afectacion {get; set;}
	public List<String> mesesGratis {get; set;}
	public String folio {get; set;}
	public String condiciones {get; set;}
	public String plataforma {get; set;}
	public String region {get; set;}
	public Datetime fechaFolio {get; set;}
	public List<ccp_ModeladorFinancieroDTO_cls.OfertasComerciales> ofertasComerciales {get;  set;}
	public String nombreCuenta {get; set;}
	public Double total {get; set;}
	public String segmento {get; set;}
	public String condicionesNegocio {get; set;}
	public Boolean tieneOfertas {get; set;}
	public Boolean existenMesesGratis {get; set;}
	public Datetime vigencia {get; set;}
	public Decimal diferencial {get;set;}
 
   
	 
	 public ccp_modeladorAutorizaciones_ctr() {
		idAcuerdo = ApexPages.currentPage().getParameters().get('id');
		idOpportunity = ApexPages.currentPage().getParameters().get('idOpportunity');
        isCotizacion = Boolean.valueOf(ApexPages.currentPage().getParameters().get('isCotizacion'));
		
		obtenerContenido();
	}

	public void obtenerContenido(){
		ccp_ModeladorFinancieroDTO_cls modeladorFinanciero = ccp_ModeladorFinancieroDTO_cls.parse(ccp_ModeladorFinanciero_ctr.getInfoAcuerdoVenta(idAcuerdo,idOpportunity,'edit'));
		tieneOfertas = true;
		statusAcuerdo = modeladorFinanciero.Acuerdo.estadoAcuerdo;
		tipoConfiguradorOferta = modeladorFinanciero.Acuerdo.tipoConfiguradorOferta;
		afectacion = modeladorFinanciero.Acuerdo.afectacion;
		mesesGratis = modeladorFinanciero.Acuerdo.mesesGratis;
		existenMesesGratis = mesesGratis.size() > 0;
		Quote quote = [SELECT id,CCP_FolioProductoEBS__c,CCP_TotalIngresosImptoEBS__c,Opportunity.Account.Name,CCP_CondicionesDeNegocioEBS__c,Opportunity.Name,Opportunity.Plataforma__c,Opportunity.Regi_n_Ejecutivo__c,CCP_FechaFolioEBS__c,
			CreatedBy.Name,CreatedBy.Canal__c,CCP_IngresototaservicioEBS__c,CCP_ConfiguradorOfertaEBS__r.Segmento__c,CCP_SegmentoEBS__c,CCP_ConfiguradorOfertaEBS__r.Canal__c,CCP_VigenciaFechaEBS__c,CCP_TotalIngresosEBS__c,CCP_DiferencialPVCvsPlanEBS__c,
			CCP_PagoMensualConImpto__c 
			FROM Quote WHERE id=:idAcuerdo];
		folio = quote.CCP_FolioProductoEBS__c;
		condiciones = quote.CCP_CondicionesDeNegocioEBS__c;
		plataforma = quote.Opportunity.Plataforma__c;
		attuid = quote.CreatedBy.Name;
		region = quote.Opportunity.Regi_n_Ejecutivo__c;
		fechaFolio = quote.CCP_FechaFolioEBS__c;
		nombreCuenta = quote.Opportunity.Account.Name;
		total = quote.CCP_PagoMensualConImpto__c; // total = quote.CCP_TotalIngresosImptoEBS__c;
		segmento =  quote.CreatedBy.Canal__c;
		vigencia = quote.CCP_VigenciaFechaEBS__c;
		condicionesNegocio = quote.CCP_CondicionesDeNegocioEBS__c;
		ofertasComerciales = modeladorFinanciero.OfertasComerciales;
        diferencial = quote.CCP_DiferencialPVCvsPlanEBS__c;
	}

	@AuraEnabled(cacheable=true)
	public static String getVisualforceBaseUrl() {

 	System.debug(LoggingLevel.ERROR, '=== INICIO getVisualforceBaseUrl ===');
    String hostname = System.DomainCreator.getVisualforceHostname(null);
	System.debug(LoggingLevel.ERROR, 'HOSTNAME VISUALFORCE: ' + hostname);
    String baseUrl = 'https://' + hostname;
    System.debug(LoggingLevel.ERROR, 'URL VISUALFORCE GENERADA: ' + baseUrl);
    System.debug(LoggingLevel.ERROR, '=== FIN getVisualforceBaseUrl ===');
    return 'https://' + hostname;
    }
}