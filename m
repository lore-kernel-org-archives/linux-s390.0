Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862231;
	b=NttUBc7ubME1Ol7Ng9ixXiUarW28kDHRUDn2/U8a5cMe9Ynb4MHHH+HGyWq7BQEoxBOd
	 T01vWGkss9QYcrd69eX2xJGoikLVoSHVzEXPWqIKfVaO6FoMbegcuSa0EIXSlpLkNF9VT
	 FYv4l2zDDHK4dcCCye/8Wgaur+TshOJhDs2rM6z+f9YAjm+SahcX3L7dPhrsjswKA4T6N
	 IQi0yOVwj/mJdchzPWYEyih4xtqZO2tp/vAstgYMo//7BKp6GppaXFZ9YAKyZTBuW+/jc
	 SfdcvGLTgOqaUXGjwCGnrrrkU4JB8xgx35jbCHiQE6dftyLTsukP7jmVf0sX5owXuPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ViJTCInJ733yYsvv660NcANafonEGKHpsZIn+jczcpY=;
	b=rUfrktKqh7vTrlsQkQXVyHKFjYOCfi3IBZ9BXzfItzoU+K2xTsFYQupOTF+Pg7r52IL6
	 cXScctrhc5A6+Q1whyigxSU8rEaUe+y9i8XUEzMq3p/nvK/cMePsIbU5Y0PEEN5s9v6VE
	 S+dtTw6OMqbGOHa278Pt09wxD5bSZwKihln/CmiuCTvnNqrXdDXIKo1tF5OmRIGY43uJS
	 thWzVZHYcaEv/bpHzuHkA2Iaf/U9K0b2nLZwQSbiwxLVnWQV8W570fx0/xfRuWdAj59j5
	 XVtU1ROcBQO7cNKfPNRSXjw6PKPEga4MP2LhXWTTZNYHUqhq0cTk1V86DutrqwxqYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FOtq7e5l;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD17606A336;
	Mon, 21 Dec 2026 14:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD17606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FOtq7e5l
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUNuk1444653;
	Mon, 21 Dec 2026 14:10:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ViJTCI
	nJ733yYsvv660NcANafonEGKHpsZIn+jczcpY=; b=FOtq7e5lnGUN/bispzNfYu
	vz9D2MpoBBFzow6hDaziIP7KPmne1JoxJAwD2sZKy7smAeXkxeKU1SpDGw8lmb0w
	Pg9jY15+mSlJs3jbQbUXibdQTMn7TLt21cF/m3bRFzCr3/DPAVaqxYt07A5/+fb5
	YFeTe3kIsw1CHcJZkxGhiF4RD7/QGp4EZ/VhNvA6tDXZWXc29bp7TsfcSsXm3bzL
	HJvORcZGX96fHPgajnntJVOAsLcg2N33dPGtd87GVfmVp57n9fD0vStgGzpQNoW+
	SuKq4bsF/hE58KMJfSS0WlKrHb01Y4DfLsvMqOlS9Tp7YuvtkE59WtUBvtE5HDEw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk8xst-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYPAN3214418;
	Mon, 21 Dec 2026 14:10:29 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw817-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:29 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEAS3G33358406
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:10:28 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 47E675803F;
	Mon, 21 Dec 2026 14:10:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 82A8558060;
	Mon, 21 Dec 2026 14:10:27 +0000 (GMT)
Received: from [9.61.137.152] (unknown [9.61.137.152])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:10:27 +0000 (GMT)
Message-ID: <868af549-e536-433f-813c-69fd9ee86f1f@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:19:07 -0500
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
Subject: Re: [PATCH v3 6/7] s390/vfio-ap: clear matrix_mdev link for queues
 not reset on unassign
To: Matthew Rosato <mjrosato@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-7-jjherne@linux.ibm.com>
 <39f645f0-0cc2-47f8-94c1-1ad38d2510b4@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <39f645f0-0cc2-47f8-94c1-1ad38d2510b4@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: naNSXSNiA2bQjuTEwH-bcBBHPkJZposj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX+nV8R1uBHsqJ
 aLktfYLxsk5VuPh96TtgPlcZ2gegkYbxOdDo+8ZX9jvF9Lkhdn6mzrbNnJmuiX445xvF7ObbDpc
 sBcnLLHl51d/gLfCi1GJJ/yeaBJqPpg=
X-Proofpoint-ORIG-GUID: naNSXSNiA2bQjuTEwH-bcBBHPkJZposj
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b293355 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=XVYg7UvT3n-aCRyOie0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8+r/qABW3050
 noFylJojU1l6mZNBabw32VUTMWgDGzqU/qVuzQPYHkaBN0tP1nypcJ/rk9urqCo5nS9jIHqO0V+
 ZKBu4XILVmdqh/iLk72mDvz2h0ZeikqLbRZN3JIbPWIL16LM6zgmu2gIa3Y3oq0rWmXvu9phmd2
 hAAF33JDryHBJXjPiLCHlQsl18IBuSV5jxLI+31riFya3JdyG3q8h6TqN6Z7W6x9A4kZiM4Fur+
 Ggr/ea32M5BOLgPNdrk+8gA1BJHyndulBt1pPues7xECQFRQjJ70kM+Fbxkwok7Gcu7RwEVgYVS
 NvufI3iLS/5mF6ZgLETqKZuK0eTvV5e5OBKzBGFZLTywkSim2Oy2/WHNByT11++i+2VGxy9Vjm6
 GDb8EW2K+F2MuyyatDqmK7TvFsWcmUed7fLGM3AckI+n9OqRwGsEr1mQ7FIARY5Afkljfr8J+v9
 I3FNqqkF7xgSHDWQTew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033



On 12/15/26 9:40 AM, Matthew Rosato wrote:
> On 12/11/26 1:39 PM, Jason J. Herne wrote:
>> When an adapter or domain is unassigned from a matrix mdev,
>> vfio_ap_mdev_unlink_adapter() and vfio_ap_mdev_unlink_domain() remove
>> each affected queue from the mdev's hash table. Only queues that are in
>> the guest's APCB are added to the reset list. A queue that was already
>> filtered from the APCB is unlinked but never added to that list, so
>> vfio_ap_unlink_mdev_fr_queue() is never called for it. Its
>> q->matrix_mdev keeps pointing at the mdev.
>>
>> The mdev's matrix.apm/aqm no longer include the adapter or domain at
>> this point, so vfio_ap_mdev_unlink_fr_queues() called from
>> vfio_ap_mdev_remove() will not visit the queue either. When the mdev is
>> freed, q->matrix_mdev is left dangling. Later paths that dereference it,
>> such as vfio_ap_mdev_remove_queue(), can then access freed memory.
>>
>> Clear the link for these queues in an else branch. Queues that are added
>> to the reset list keep their link until the reset completes, as before.
>>
>> Clearing the link has a side effect. vfio_ap_free_aqic_resources()
>> needs q->matrix_mdev to unpin the NIB page and unregister the ISC, and
>> vfio_ap_mdev_remove_queue() calls it for queues that are no longer in
>> the host's AP configuration. Such a queue can still hold AQIC resources.
>> This happens when the adapter or domain is removed from the host
>> configuration while a guest is using AP interrupts. That path only
>> clears the shadow APCB bits and does not reset the queue. If the
>> adapter or domain is then unassigned before the AP bus removes the
>> queue device, the link is cleared first. The later cleanup hits
>> WARN_ON(!q->matrix_mdev) and leaks the pinned page and the ISC
>> registration.
> 
> Does this make us more likely to now hit this WARN_ON condition?
> 
> I think this fix is needed to get rid of the invalid pointers, so:
> 
> Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
> 
> But I'm wondering if there's a way to re-work the "adapter or domain is
> removed from the host configuration while a guest is using AP
> interrupts" path in a follow-up.

In all normal cases filtered queues either have their resources freed, 
or do not have resources to free. The gap here pertains mainly to hot 
unplug/replug scenarios whereby resources are not freeable due to busy 
timeouts at AP hardware level. So In practice, not likely an issue. That 
said, rework to close the gap is on the todo list.
