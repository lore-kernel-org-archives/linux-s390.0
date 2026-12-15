Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345661;
	b=y/WaS3BkK+/+GyKzVLq3R79w/+v/tYCE21+1zhHiaalQDOPV//q/59mo2q4DZV42U6oE
	 2LJF1EsBF8Yx8XXSTYwPd8Dx2B6LO7QuhxAn6LB+jvamssBl96noLulPV+1yfGz4nlt6G
	 QeZBa8aJadToKGufLGfm7o1Zqy3bYMYMw/CATE5LLz/Fr88JWWMGaZ82SjKnC7f2IgP2H
	 yGqjpkAPM34PpXarFywxTh6TjETUtyutUaUE/kWMH7SgIP6YuvmrH46f+MZOxjt8EG2SX
	 rRUP4m3eE/6mO6jPBzE2ODcQlEQRk8uBKd7c1SVgBHC3lBKpOCnWF4Leug7aKWMFVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WbW5BiFf+rIgV0VlYqIJI0iNyYdaqSPc+CBtGOpuvU8=;
	b=KLq0hpSjgV40kQanNQoVBYDtfRxFOauEasXAkl5Fx6sqmpMhMuGeqTG/QmZ5FBWlaOf2
	 KbWKDtm3Uybp3oPEdP6Va6JYAhomPbLARNYWe1wP3G+JCgbKBxcCWu2yzG2pqMQWw0JfA
	 ZyfNTkOAzBa1TI3bmSNV8DjKk05TDlWP9xZnUVWEMLqYSwon92jlQ80mbK2b1soDrEGte
	 OOmbNf0PklbfX7din6iXPLkAdDULvKh9kUDEMg1aoZA2xF04p3GTHZGRDUhH+BDXPbYVj
	 OOS9vdIgnDsPDhSefzkFxYUt+7zcMbYXmbD7f/2LMuG25Xg5PYqmxqlbcdOMHD9jFyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jdS1DJNf;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6975B606A31D;
	Tue, 15 Dec 2026 14:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6975B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jdS1DJNf
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0GIa3555428;
	Tue, 15 Dec 2026 14:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WbW5Bi
	Ff+rIgV0VlYqIJI0iNyYdaqSPc+CBtGOpuvU8=; b=jdS1DJNfAFjnuRubWDvT3+
	M5LO5itYv/GMsgWaUIyn8fJJyD0/MrJtkk6bLwaHk8Av68kbigSLSKKndQjtz6bZ
	BxGEzn4BLboB//oLWuGzaZIucdvqHAcmskoe1HSb01j8L3lfxYbtsMujSrnVrsnF
	3BltuAuFzDWOuXznMXrUvbwFl18GEbx8xcF0N50vKBTWgrRl8TtjHNPhO5Vg6pHK
	rm2GyYNQRG7r0coUHzCyH3WkUJjql8G1PC9EPEY5fXRIaHPwCFTd9ykbasm59ZS5
	F7Sn6E8KKz12cQoNTtp23ASIcQ8n2sdm+U4Faal+YmiTTu8rMI2lKzoMhUolt/Pw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfq72j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:40:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4MnM1379058;
	Tue, 15 Dec 2026 14:40:52 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghmdn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:40:52 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFEepLJ13959698
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:40:51 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B52DD58052;
	Tue, 15 Dec 2026 14:40:50 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6429758045;
	Tue, 15 Dec 2026 14:40:49 +0000 (GMT)
Received: from [9.61.48.250] (unknown [9.61.48.250])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:40:49 +0000 (GMT)
Message-ID: <39f645f0-0cc2-47f8-94c1-1ad38d2510b4@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:40:48 -0500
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
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-7-jjherne@linux.ibm.com>
From: Matthew Rosato <mjrosato@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261211183954.526982-7-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Gyj1ARtMIgD_QRtTRX8Dy1_y9xMbjstr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfXwFwseDWgsXtM
 S2sS5eWD2zBTDpbAIAlSIwe38PP0fIkwuSdRmkaIJg88RBwFtOZYMWOKfCrQ9yjslv8AtkIVYlw
 E59hxhCD0RUYwh9X6gJrM7QTzq8d22I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX0BFBFRa8BMgm
 sUXX7+PJZlU1QUmG+ytfEd2aW9EJPLb1JdHT8zqxQmbyenz5jwN6NWcFCrgpC4fgsheEbDxXN2W
 NwJ+zGEOqCn57KQeISog4iSHmVvXUboz/lKI5q1EmIAEjdxRvftG64CD44WsB2JDIjQBjy2ZPs6
 B3YapyNrGEPl/4pqz5fXn00TFWiTdIDNHrykPbQkIpXm3/0zY/Jmn1lj5lzypd35K+ixnHLcs8f
 GksfYvq8IAgCRIH0erWMGZSZLH7clpVSPBoWrFs7oBrajW90qXVKHB1ZcbINioTyTnsFT5ii4xZ
 prTU69NFQ2zLdDNhfz6dfKZznx2R1G0eidEm5DlEVcjSo9w9BCsYcpDVOBErnkrltbcwvV3kODk
 3G/rLJ6prxagUo3UdD85rNZp0FiH5EKqKeKuP23PnHi/1U1RwDt45zgJsrIzfOmslEmROtgx/Zz
 NaT5lsEY/SHS6Yxli/g==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b215174 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=2Zm6pdTPE0m2N4LzJE4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Gyj1ARtMIgD_QRtTRX8Dy1_y9xMbjstr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150057

On 12/11/26 1:39 PM, Jason J. Herne wrote:
> When an adapter or domain is unassigned from a matrix mdev,
> vfio_ap_mdev_unlink_adapter() and vfio_ap_mdev_unlink_domain() remove
> each affected queue from the mdev's hash table. Only queues that are in
> the guest's APCB are added to the reset list. A queue that was already
> filtered from the APCB is unlinked but never added to that list, so
> vfio_ap_unlink_mdev_fr_queue() is never called for it. Its
> q->matrix_mdev keeps pointing at the mdev.
> 
> The mdev's matrix.apm/aqm no longer include the adapter or domain at
> this point, so vfio_ap_mdev_unlink_fr_queues() called from
> vfio_ap_mdev_remove() will not visit the queue either. When the mdev is
> freed, q->matrix_mdev is left dangling. Later paths that dereference it,
> such as vfio_ap_mdev_remove_queue(), can then access freed memory.
> 
> Clear the link for these queues in an else branch. Queues that are added
> to the reset list keep their link until the reset completes, as before.
> 
> Clearing the link has a side effect. vfio_ap_free_aqic_resources()
> needs q->matrix_mdev to unpin the NIB page and unregister the ISC, and
> vfio_ap_mdev_remove_queue() calls it for queues that are no longer in
> the host's AP configuration. Such a queue can still hold AQIC resources.
> This happens when the adapter or domain is removed from the host
> configuration while a guest is using AP interrupts. That path only
> clears the shadow APCB bits and does not reset the queue. If the
> adapter or domain is then unassigned before the AP bus removes the
> queue device, the link is cleared first. The later cleanup hits
> WARN_ON(!q->matrix_mdev) and leaks the pinned page and the ISC
> registration.

Does this make us more likely to now hit this WARN_ON condition?

I think this fix is needed to get rid of the invalid pointers, so:

Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>

But I'm wondering if there's a way to re-work the "adapter or domain is
removed from the host configuration while a guest is using AP
interrupts" path in a follow-up.

