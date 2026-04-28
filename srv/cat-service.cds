@odata service CatalogService {
   @odata.draft.enabled
  entity Books { 
    key ID:Integer; 
    title:String; 
    author:String;
  }

  entity owner{
    @requires :'admin'
    key ownerID : UUID;
    category : String;
    item : String
  }
  
  entity costemer{
    key costemerID : UUID;
    name : String;
  }

} 

annotate CatalogService.Books with @(
    UI: {
    LineItem: [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: title
        },
        {
            $Type: 'UI.DataField',
            Value: author
        },
 
    ],
    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: ID,
                Label: 'ID'
            },
            {
                $Type: 'UI.DataField',
                Value: title,
                Label: 'Title'
            },
            {
                $Type: 'UI.DataField',
                Value: author,
                Label: 'Athour'
            },
            // {
            //     $Type: 'UI.DataField',
            //     Value: SALARY,
            //     Label: 'Salary'
            // },
            // {
            //     $Type: 'UI.DataField',
            //     Value: STATUS,
            //     Label: 'Status'
            // }
        ]
    },
    FieldGroup #AdminData: {
        $Type: 'UI.FieldGroupType',

        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdBy
            },
            {
                $Type: 'UI.DataField',
                Value: createdAt
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy
            }
        ]
    },
    Facets               : [
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#BasicData',
            Label : 'General Information',
            ID    : 'idBasicData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Target: '@UI.FieldGroup#AdminData',
            Label : 'Additional Information',
            ID    : 'idAdditionalData'
        }
    ]

});

