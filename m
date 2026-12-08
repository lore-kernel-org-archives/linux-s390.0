Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742875;
	b=e23F9leCKPpRunAxiio8MOuMgR9DQ1w/a36auYeZs6grfUAIOdTySW/jQst6vEb0Dwh2
	 vubKFL0TbJEzevAF5JXk7Ao+ZyF54pF+Ne3wQektDhUumL9MCbrQF+2/s8gJCtN5nIjuX
	 /rIZPLDWMhHXxgRQgB/hXxTuC25+gf3cxSzvygqqBnQAYEAwj4jLUzbr8CBF7OmqsVXeA
	 GGg0SgMs2EDCBYuA0nx4X7jH8ja5DWlj6LfrVFtlkwKr1VNYR7vYJ9XlpwIqutyL4/GYG
	 R9SlOlyuNw2uH07ajmwE3qj7l+fRP7HW2x9EyYQlkbw0xLs1KfCASPpzc/0W8tKaRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jqNv9Fl9yJz0KMhDvXAo7JkI7F1k4I9vLK7XpjRaa44=;
	b=YgwGEqA04fAg6QGyDuwVA/1QvzjIY+DYzpqA6QnnkUUgo6wFHdPKIMJzdt7koy1rQm4S
	 OfiN8pWWLoLLSTuy18I8XgHE5zIVt7XGvY9AJRTj5ig/67aifogRD1Jd1tNy6rFajnqsA
	 tr3SHSIV9DaGTpVlEjd3XZbdWSAHtE1yEVXUF43pKkjgpSOou92baW9ol7j9lk2tU+YY8
	 iALN/UsEABEqIDHQUwsA0kLxdYbK6tXYu23+DYgWSguXWBX+cgyue/Y/xW/AFobyTLiKW
	 oAx3VBqavJo9a0dTMdv0Zj/bx7OPvufP2Jk4vNdVDeSC7V7OvqNJnbx7WfYRW4XLuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Op+iAxuV;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA63606A33C;
	Tue,  8 Dec 2026 15:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA63606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Op+iAxuV
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F06bA1166897;
	Tue, 8 Dec 2026 15:14:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=jqNv9F
	l9yJz0KMhDvXAo7JkI7F1k4I9vLK7XpjRaa44=; b=Op+iAxuVglbWB8kU3aWNZp
	2RpO0dLmrJuwASj1hB4VtrxEZWvMIukHVO3xy9WPq/m1Zq7b7eK2Fy810Ju039rk
	fEi/ust24BNMjbBIhnwgYr0zz9DJaDoRdVKHzqw9DB9VZ3rVTK8UFBjv7ubJVNQi
	bE/OTYTvrdPVyVYSHnSYWqwvcQp4mY4jPO/bbq/GT+EH4N/XKwDc5G9wyh/yCNkC
	CmbuCuceZ1rL6caf8Na19P45CiAC1fIYXW53hISXIKAu4RTmDf6mJBVtlZbIFGzh
	UIgYXWXNs/lEw7KmsEPtkhNJW3BDX5nM4R51YrcAGU1yHjyniCKXGu7cNl2uyspw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3xpd3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnOh61190650;
	Tue, 8 Dec 2026 15:14:33 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehas41-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FEVXK16777930
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:14:32 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A208D58061;
	Tue,  8 Dec 2026 15:14:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 347C35805D;
	Tue,  8 Dec 2026 15:14:31 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:14:31 +0000 (GMT)
Message-ID: <339a8ae8-0edc-4df9-9c6f-9313630d8118@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:12:48 -0500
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
Subject: Re: [PATCH v2 7/7] s390/vfio-ap: Fix resource handling for rejected
 AQIC enable requests
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-8-jjherne@linux.ibm.com>
 <sashiko-outbox-256246@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-256246@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX9td5Cp8QOSH6
 faatTfmsu4OBitB4d11elqmZF8DmwnzXRdPJ2TtjRJ3bUy2rGblZjtx29DttQ13EP06EP3w6SuR
 A5wOLrcfZz7Jo2Szw8gzXP2b7xYokJsgRRP4QLmIsgbQEYzZ6gK9HQmQe8oDdM49TJATeXXAPK5
 lhkMEJoDRXlNzjzSB1v+6UC88Y8NXHMMFbZ5v3LfqTYapqlrd7G+xmZDMIr1PARINYhyofRGN1v
 OoH3D0/tGERqFVo0YmOH5KKp9Ws465CLmsFjaPaUZKTF39ovntQUN0DGulI/W1/qU/x9lOOQip+
 2CvX2XqY7jUPi+1Xu4Vwt7hP1ODXYj6TI4u7lXhSJx8r/q4tYYwroeDdFgsRKkfIjrmOKml1nLO
 Vw1DXoXqAuiXJ/Eg6fW3jrabiuonv4/0Z1OO4WdKPgjD05l3zTLr9dpL/MVbFk/JRUV47x/59x6
 YALg8TfLnm70dqGzPaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX13NCiD6DqcK0
 d6B5f9bE2GH0nqOiHIXNmo18O00HGF2+LAHXM+hrr3jWsQat+H/eTpJLGugEyczxWvVZflA9hEe
 1Jd3LY8C0btRo2O4FkcDfDkjTUBXGco=
X-Proofpoint-GUID: Tk9ecwwHz6rrC2CDZMM1SasVxJwps0JS
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b181eda cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=4DhotEaxdWa6Bfeytq8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Tk9ecwwHz6rrC2CDZMM1SasVxJwps0JS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052



On 12/8/26 6:02 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] s390/vfio-ap: patch ordering breaks build of 3 prior commits in
>    series
> --
> 
> commit 926bf789f35e924f722322b5e873387a4eee0922
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Fix resource handling for rejected AQIC enable requests
> 
> This commit changes vfio_ap_irq_enable() to release the newly pinned NIB
> page and registered ISC whenever ap_aqic() does not return
> AP_RESPONSE_NORMAL, instead of calling vfio_ap_irq_disable() on unexpected
> responses, and stops logging AP_RESPONSE_OTHERWISE_CHANGED as a failure.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index d019a2b48f95a..fd068bb6c722f 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -531,21 +535,24 @@ static struct ap_queue_status vfio_ap_irq_enable(struct vfio_ap_queue *q,
>>   		q->saved_isc = isc;
>>   		break;
>>   	case AP_RESPONSE_OTHERWISE_CHANGED:
>> -		/* We could not modify IRQ settings: clear new configuration */
>> +	default:
>> +		/*
>> +		 * We could not modify IRQ settings: release the new configuration.
>> +		 * Keep the previously saved configuration: for most responses the
>> +		 * queue is still operational and the hardware may still be using it.
>> +		 * If the queue is not operational the saved resources are released
>> +		 * by the reset/unassign/remove paths.
>> +		 */
>>   		ret = kvm_s390_gisc_unregister(kvm, isc);
>>   		if (ret)
>>   			VFIO_AP_DBF_WARN("%s: kvm_s390_gisc_unregister: rc=%d isc=%d, apqn=%#04x\n",
>>   					 __func__, ret, isc, q->apqn);
>>   		vfio_unpin_pages(&q->matrix_mdev->vdev, nib, 1);
>>   		break;
>> -	default:
>> -		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
>> -			status.response_code);
>> -		vfio_ap_irq_disable(q);
>> -		break;
>>   	}
> 
> [Severity: High]
> Does ordering this patch after commit "s390/vfio-ap: Hold a private NIB
> page reference when a reset is unconfirmed" leave the build broken in the
> middle of the series?
> 
> That earlier commit adds a second bool must_unpin parameter to
> vfio_ap_irq_disable() without updating this call in vfio_ap_irq_enable().
> It and the next two commits then fail to compile until this patch removes
> the call, breaking git bisect and standalone stable backporting.
> 
> Ordering this patch ahead of that commit, or updating the call site there,
> would keep every commit in the series buildable.

Same issue as reported in patch 2, I addressed it there by fixing the 
unintentionally missed parameter (for v3).

