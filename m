Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826589;
	b=gA7RNBbTXkJyNL2s+pNFn6l6N/pqHgjnZYp9o5zH2RTNBzlF6YpDmrmyYA2Lb6CJlzEG
	 LgH3MAevo/T/RkJeXSUX0jeezW7vbtWbZtxYMm0uze0HXFcb0WX39zr85TWbt3/XIt211
	 gjf6XbNSPTMdmypJuQ1P4M+DUeqO69oG6j0IaGdaMBgxieAemzCnRn/Dz6LTLsM8bz86F
	 B4XoObBjrYEBY6vVTF/mGtC6ycKRAq9/k/zfcfeNtUmOKLhld1jc1eZIN54UR7cbXEldb
	 ijo0C2+PQCNDit7erT9fSarcILnCgtYH73XXQYcTwUoywkmExiOgGWdgR/YdqZowELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=otqDFHNZSsFv719Gn1Ez4UkMGDYTUQ2emglRT2hrx8Q=;
	b=GMmcTs14VGfpniVCGzoHMsP0aCUVSUawdthA7YxgCwgbtpkbKRj+w6X5VNOAf7lXPSpZ
	 qbMnY9bP1WR3th7nDrxi/U8tLV/cMU+ovGL6+xsZSuhYFHsTlj9LmlWof9C8L9En3QJph
	 vSDywb/sWjqe7QUfpUsw8eTgtAsLqkYg1SRGw+jbCJLeaUw7du3jPYg6s5U2brMx++LF/
	 wd0ADodHMnJFF8Xi6X7UT9pnBJj4alPP4S2c7Px2bpcHqCfU+D3KXj6PapeBjt13/J9If
	 N7FWO7CxNYT0wB/m/OhuPDQQhjK9kuJl8lVHcArhXbW2QCY9PSbpeQALV0TkiHL5ljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FC4s4dV8;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E071606A31D;
	Wed,  9 Dec 2026 14:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FC4s4dV8
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUAQ73645425;
	Wed, 9 Dec 2026 14:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=otqDFH
	NZSsFv719Gn1Ez4UkMGDYTUQ2emglRT2hrx8Q=; b=FC4s4dV88LQmw+6qPL95Wq
	pffKNvxGyaNm7E/kwWvjah1RzLvjaxF2RBaAEa/iCO8aeDVYNlUXeuK7ZVhTedqX
	8Sc6OpnK3MXY9by+OJgTnO0HcMYvWX5hvmk3wXH/hEJawCcNj8vnt9Yk+R53eoMN
	1NUBqJ6a5PuFEZusEECQwTk56fk8q4/riKjyo+bz1U+ogo+xaZsB15Qq2BzMAnpN
	UblEEjTA5aCp7KeWgI+9Nt5dLMmV0xtcx2U8PfVw9pfREh7UVj7BDTUlYMxhI0aT
	00WKE70E1rPkvrE1feSZcrd6QZtV31iSakpgKBCGniA17hTBuFIyrLDiJjnoZJaA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43c53h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:29:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYRMO656618;
	Wed, 9 Dec 2026 14:29:45 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69ptc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:29:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9ETh2q20447828
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:29:44 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E203D58057;
	Wed,  9 Dec 2026 14:29:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98D9C58063;
	Wed,  9 Dec 2026 14:29:42 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:29:42 +0000 (GMT)
Message-ID: <0dc206ab-4317-4ece-85be-d7f1f5120abb@de.ibm.com>
Date: Wed, 9 Dec 2026 15:29:41 +0100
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
Subject: Re: [PATCH v3 3/5] KVM: s390: Fix race in _do_shadow_crste()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
 <20261207170946.56593-4-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261207170946.56593-4-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX9NmAH6o6O9SY
 n8Zpxa/eF8ZsLB7iLeWkGNUKpcJjUmKJZ6eD4pMf+YGUFW1JF0MBbP4wfFNM/gdG4eBSDIFBMqU
 /biuSnkPiZcyPvliH8e5xz4G9syrggVuJaPCX7rXusebLA3XuBewIUDH4HP3ceL88KUiQFgfua+
 0wRIfU9a79sD1QjzjS7g5TqnEXKk3A4qcJXk3ZjppsujahymvkPmYFii1a4fJ1/GKo9ZTlehVPw
 LBUoBvHMfQCHaGVA3QjNrDKM0MFKuAMRV+NX55kAIvBN0PVRwCnhX+UH//69xkXxIVYcG5dv8Zn
 jA86zBsDkYnlqdV+ojaSztiyGZZFPj9QSf5bho+dEK+iZGDKa5ewojUxXIXdm/43aO2/gObWsb5
 HYIxUxCWwIaaKtsxPWFh9+67qTG809eQ2TxrW4AY1GDCHK2PIWgUJ4oUr8wPm2zjyFJR4UILgfv
 abKF0BqumTA8GeaTOHw==
X-Proofpoint-GUID: 42Re1OjxNkzZH0hG4-OdxFpgofbHWrHq
X-Proofpoint-ORIG-GUID: 42Re1OjxNkzZH0hG4-OdxFpgofbHWrHq
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1965da cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=HywabYqFRRpn1s8XmEsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX6KW8dAnCT+Hu
 Rs12As+tGmXc6bQFJh5FC54mTYxoqkm2r8UdZGdary4ur/pzFshrDHcwKTssCjffw2DgR5gYtIW
 WA7IXd0ew1TW10+zTWXBa9g4cFtGW1s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> The compare-and-swap loop in _do_shadow_crste() does not check whether
> the large page being shadowed is still large. This can lead to a stale
> entry being installed in the host gmap.
> 
> Fix by checking if the entry is large, return -EAGAIN otherwise.
> 
> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/kvm/s390/gaccess.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
> index 158af3415e2d..505390a80786 100644
> --- a/arch/s390/kvm/s390/gaccess.c
> +++ b/arch/s390/kvm/s390/gaccess.c
> @@ -1481,6 +1481,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
>   		if (sg->invalidated)
>   			return -EAGAIN;
>   		oldcrste = READ_ONCE(*host);
> +		if (!crste_leaf(oldcrste))
> +			return -EAGAIN;
>   		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
>   		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
>   		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;

