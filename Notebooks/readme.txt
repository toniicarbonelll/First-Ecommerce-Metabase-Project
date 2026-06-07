The first notebook was once created to read and organize all files. (0_ReadingData.ipynb)
Then the notebook "00_ALL_ETLS.ipynb" was created to process all data, but we do merge it and clean it and store it to our DB. Thats what all the other notebooks are for.

................................................................................................................................

The ETL notebooks are created to process and organize the data into master tables. 
We need to know which fields are shared amongst datasources and are the most relevant in order to keep them. 
And we also need how to process/understand the data, along with how to treat nulls, to fill those mastertables.
Then we need to merge all data, clean and perform some modifications and then we can save it to our DB.
