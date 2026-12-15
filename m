Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344491;
	b=Sz/X3o21xG10P9VsZtQ8pj3U1BaJiEwR9p35sCx2n0RaZetWI7KNH1gxrepS+qBNAc2m
	 a0i/9atFe/NNmfk3BcgIrkHIjBGh1scR7VqTAhdh+SXF9l0E/nwOasYbXya0ODwi6bXK2
	 xhbgptboJlKOelhYcTItmYFO9d6YmkAJhh6lyU52CNRRdKhTHsAUbmf+BixzX1WqjePiD
	 PilPibMNwYF2JuEni33qswh3/HUPU6YM6T5Fkp/sht96ZI3K90Ag+1WgyP6PfoGBGFSlm
	 m3cVVj2HZAoh3dab8F1IBN5rnRTXqMILa83cfzYtuYgVCVQFveqhzwisCx2+J8qPJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zLh0AWFvzPd0h4ZYkO0xuYb67rJltHC/FbKtIWL40dQ=;
	b=4ocB7khtNtz+YB9d8XEKCj2xWecipcClVLYCaN6TSviw7d3VwkpCU0hLrJgKNg85OP4W
	 JPmjgOl4uuyHphW/pxgLoxAUpYvzdKiiVTayn/xtY3QIEHvAids8Pz622K2ib5dSdK5+7
	 hCOhWFsly9rNXymDi4mUsBuwB7fCrUkRJzplF49bA3KZLhgdy6R4yHHe2f8A3YfCPDuD2
	 4pOgAmtplFbt9sw6Me4iH8j2nx4XQV4chkxbIEO8/2IJu2nyzebXuh+xEQGmi0MAO1Eb5
	 LPbOwQK6j14FIg7yhYRDpIfzAZy1KkA5QlaoxY8hLAnkfdwn3wwkFcxmwrNTDYxwPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="F/6rnjAL";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42107606A32C;
	Tue, 15 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42107606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F/6rnjAL
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0PE1665064;
	Tue, 15 Dec 2026 14:21:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=zLh0AW
	FvzPd0h4ZYkO0xuYb67rJltHC/FbKtIWL40dQ=; b=F/6rnjALpSsLG6YIAFf8bS
	wHctjPdcs42LrzekJOqVrb0MkOeJGubAFhEFMktOaqTcTgp7C0K7bMUU2Tz976Pk
	mUbS3+xRk3HSpbFDkgIQj3Q/mT/G62NKKUsSHAkWXSlVk6wL3GpcqUx7KHwGruqV
	kT8vz1j6TnxI4n/UYRjpUtTYBnUzm4X0E2kIBhLIljKO6mFX8M2Tzuue7aMknq+O
	BgPNu2QL3hd9pQNRr0v4t1shMgLww+2PfH/aLrLoOWDONsYmVIYbOGyyElOMi/Hv
	8W62W164zlkzHWLguCT7PiRRa86kz7eGls8iqQncNhQSFsS1SiibhkFFQ7Vqdvig
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmf658-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4RHR2389218;
	Tue, 15 Dec 2026 14:21:29 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt8myx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFELRss26608364
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:21:28 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88D7D58052;
	Tue, 15 Dec 2026 14:21:27 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D42175805A;
	Tue, 15 Dec 2026 14:21:25 +0000 (GMT)
Received: from [9.61.55.191] (unknown [9.61.55.191])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:21:25 +0000 (GMT)
Message-ID: <a5350015-6fde-4ff8-959b-8bd5cf32e220@linux.ibm.com>
Date: Tue, 15 Dec 2026 08:42:16 -0500
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-4-jjherne@linux.ibm.com>
 <4cfa261f-e8ee-4805-ac5c-5d8a871d2264@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <4cfa261f-e8ee-4805-ac5c-5d8a871d2264@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b214cea cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=t7laIzxid1_yI5wkU3YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: irSlOe99zywoz0MMjhfSGkSIDtGxiBdB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3941B2sIKuYw
 jtpMzue/GXpuiVyJ7Bt3sTr+7nP61vR4f3rItVExfVb4BScS7VDmvCBd19Gup3bc2uR97zM7X2b
 BvtPhskVUhx7JB9nfgmWVMqgFVeb8U4=
X-Proofpoint-GUID: irSlOe99zywoz0MMjhfSGkSIDtGxiBdB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0LB8uwkQiaoq
 3oRHc65Uq32fNFmbfmAh+zTOWL15RcyvgAjv/ZZidY/MOw8D12QxcU3lwL1s6ATupWrRNn6l2X3
 KCKvaCHA1wfyHWcCIYRa1Zf5iJrnC7zzfq6V8e5deUrEaUPFOC8CGPedUTUh02YLu0et/jd2PZ7
 w1UTpPUjgtpBfkHI8eVNPV2+y8UQF37THTUTOaf4OPeXAg3PsmAsr/myV8906oWTqkRE174z9Ju
 hjad8YekEP1jqVLD4JjnWZZwU/l/7TzZzcY3fiAoJad5G4I5Ztv/eoM5Hgu4ow+JInyMKPI4YFs
 RFNECeiy5SMUvKbkaSCZoGKOIDm9jauxamclZt2JmKOzfpXH2YJ8rLJUaBF+0DK+Y7rIVyJUL7r
 jAp8/cMEi+x5RicmrFtFnqnjdsDuydFbxy5k4SH8kKvZMpyaJ16egwkuwggdJ81exeMuSGXcknd
 dZxE1KZtN9hdv4ywBbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055



On 12/14/26 9:10 AM, Anthony Krowiak wrote:
> 
> 
> On 12/11/26 1:39 PM, Jason J. Herne wrote:
>> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
>> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
>> reset to complete") removed the time limit, because the architecture
>> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing 
>> the
>> AQIC resources could let a still-active queue write to a reused NIB page.
>>
>> That left the loop with no exit if the reset never completes. This can
>> happen when TAPQ keeps returning a busy/reset-in-progress response, or
>> when the ZAPQ is repeatedly rejected with reset-in-progress or
>> state-change-in-progress (or the queue keeps reporting an asynchronous
>> association failure) and is reissued on every pass. The work item then
>> spins forever, and anything that flushes it, such as
>> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
>> forever with it.
>>
>> Give up after 2 seconds. A timeout does not confirm the queue was
>> reset, so do not free the AQIC resources, which leaks the pinned NIB page
>> rather than risk a write to memory that has been reused.
>> Record the last TAPQ status in q->reset_status, substituting
>> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
>> considered passable and the reset callers report -EIO.
>>
>> This keeps the original safety property (never free resources for a queue
>> whose reset is unconfirmed) while removing the hang.
>>
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 46 +++++++++++++++++++++++--------
>>   1 file changed, 34 insertions(+), 12 deletions(-)
...
>> @@ -2009,19 +2034,16 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>                             status.response_code,
>>                             status.queue_empty,
>>                             status.irq_enabled);
>> -        } else {
>> -            if (q->reset_status.response_code == 
>> AP_RESPONSE_RESET_IN_PROGRESS ||
>> -                q->reset_status.response_code == AP_RESPONSE_BUSY ||
>> -                q->reset_status.response_code == 
>> AP_RESPONSE_STATE_CHANGE_IN_PROGRESS ||
>> -                ret == -EAGAIN) {
>> -                status = ap_zapq(q->apqn, 0);
>> -                memcpy(&q->reset_status, &status, sizeof(status));
>> -                continue;
>> -            }
>> -            if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> -                vfio_ap_free_aqic_resources(q);
>> -            break;
>> +            continue;
>>           }
>> +
>> +        /*
>> +         * ret == -EAGAIN, or ret == 0 and our previous ZAPQ was 
>> rejected.
>> +         * Because ret is now 0, that means whatever condition was
>> +         * blocking our last zapq has cleared, and we're free to try 
>> again.
> 
> I had to spend a little time thinking about this to understand how/why
> we ended up here. The reason is because the previous (original?) ZAPQ
> was rejected due to the queue being busy processing another reset (could
> have been a RAPQ so another reset is necessary), busy with something
> else or because an async response code needs to be cleared (-EAGAIN).
> Maybe something like this?
> 
> "ret == -EAGAIN, or ret == 0 and our previous ZAPQ was rejected because
>   the queue was busy and is now available."
> 
> or
> 
> "The previous ZAPQ was rejected with an asynchronous response code
>   that needs to be cleared or because the queue was busy an is now
>   available"
> 
> or
> 
> Whatever you feel is more descriptive of why the ZAPQ is necessary here.
> 
> Other than that:
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
Yes, sorry for the poor comment there. Your description is much clearer. 
Adding it (and the R-b) for v4.

