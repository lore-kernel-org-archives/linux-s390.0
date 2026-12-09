Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834565;
	b=s54FIkTm+fZ5FDWgQ7MiwL+hbhl9Ej6HqEMvHyWjq+mm2HIM/3RCKw3PmoWfIit/kv4q
	 86/ge39cHWFz+pBHSUVYHrLwqtvx0J6xN3AX9mIhKF5Ul73jDvYDrEsQOCR4vaqbay0SS
	 gOVOkvMfoC4cQqcTdYc9GZ0UjeHAzwAMDFTrnyW6mcTBODBNWr/zxRxkYewPuCqycOrfJ
	 dJwGmzP++iRHXaOEEul7O33Hot1Uk5OyBv8hAC0wwq01l2NTBl1BUW4j++tF1m4DSoBI+
	 XtS2I//KcbsWF+pEMyNELj1otOF47z4nXkX4/3wkUpuHltPQxEh4NO736H0gA6nk66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nTTFRkMfbd1n/dY1tFsRPBqwNJc901X5JA9QgGqJu7w=;
	b=tO9tvZzqUeRyjgOB9IomP/YTFXwZtBPtFc2Qca1hFGdlk+hEN2jeM7S20M4vi7q1S+Zu
	 d+AFaNrRYTN5LT1isRj2a+XYLmkcTq7lTO5icRwB8m6i6O4lWuCzO78xi81y+FNAkZEdD
	 wTOLO3mGMdFmnX8mDdDALfe5k4v88xwZLWT7SS447lBJmpANxVcYjXFEOC5UnmXCIl5fS
	 qvwiMbMVNXCDo7T7sW7+E+sSnvLAsNFhBzPSRBWxSUKyXP9MnSt9GmzNT9IIFM2ctHkaU
	 N8GmJvvUVLAuPHluip0Sib4IAjowhFOdXYGnz68Y+IDoTApx78g86Rnwnm/Ydz1cjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Eis7ZjaO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05590606A32D;
	Wed,  9 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05590606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Eis7ZjaO
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AW6cJ1847725;
	Wed, 9 Dec 2026 15:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=nTTFRk
	Mfbd1n/dY1tFsRPBqwNJc901X5JA9QgGqJu7w=; b=Eis7ZjaOkgMANpY6nbz5gb
	zl26NoI1ZW1oOOS9CO7JDG4C51eRvzLk84RlzoWXORG/xSQBDCpqjxSN9mlk2e2m
	K0asHGaZIupgiTtuvQ6fw+JnjNxlbF9z1LbmuFlbfDqlzZNp/mjItDLtbAvEC+Yj
	arahJ8nUcTYQsbv0ZkmQHM5Z6U+p63JCOl1W7rSfV5Pxwq6abekBbQlB3aZYpRkU
	+FE+AKCykD6xglk+dyBHTVP/A3a7YC0HQH5LFBxR4ZxKoQfLudvBmFXVDh57qtu9
	qA964tvaacpP6S52iUT3bfZQDQTRLD8VANfeviRA7GErSNqfjU/LQV6cvWEQgx+g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qvb2m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:29:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FH9kd2500670;
	Wed, 9 Dec 2026 15:29:28 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehfabt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:29:28 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9FTQNU22217286
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:29:26 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F0905805A;
	Wed,  9 Dec 2026 15:29:26 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0CDD15805E;
	Wed,  9 Dec 2026 15:29:25 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 15:29:24 +0000 (GMT)
Date: Wed, 9 Dec 2026 16:29:22 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@de.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: Re: [PATCH v3 5/5] KVM: s390: Fix dat_split_crste()
Message-ID: <20261209162922.3004bc44@p-imbrenda>
In-Reply-To: <8a8efda7-cd26-4f11-ac13-b1781b539d17@de.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
	<20261207170946.56593-6-imbrenda@linux.ibm.com>
	<8a8efda7-cd26-4f11-ac13-b1781b539d17@de.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: qalZ3yw1EbEaSByMMxJqVmkawYunGtSr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX18xkajDHQdBj
 rywLnHCjO8VHBWSMsgajeXEW+wDQpGjYCvxwhCjcpZnlG4geNahFqgddIdECYbHQ0SDtcly/GAW
 GUM78KhoMlh3SlV/tVqZvEGW0xPzpPAq48NJ6jITikGvmln4RQWn9p1cX8pmnuarjl9dAgvb7cK
 obvVFYobJiR5WFOi+Fazs3ygvNb+3PiuBjhRv+zJgSxs3Y2FS+x4onK/PjTkxUsdrWAWyZ3GQSn
 E6Sgu7CSuRQT9AYyeimd9BIe4F2R2PkJXIvreSZficQjBTG184KPCa5zNHzmVFpEx++3iQwjtP3
 C2JlIOzodmb5Ao03uFKBrCu0rW4L9K0ByHpZkD1N3N/osvhaYyXJOpY9TgrSXQqQxjNc5xzdMLE
 Wd+CvMPpBJdlTMaAaLpTPQ3aeOebNIScu9ysiNPRihls6g23JhSu1SUp3wKhU26y4uAF9jOyIgq
 7dZRjUTYT+4Vgb4APzQ==
X-Proofpoint-ORIG-GUID: qalZ3yw1EbEaSByMMxJqVmkawYunGtSr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX2ODwvzWVauP4
 joRJvrOyY4cUeMChlm06li/T6GV4G4+Y5QjB+5LfuBm0+xu61RUfjJhH2CH2YKkm9w+zzuok151
 VzS+ci2Harzx7wxqEXDIQddJfEwwjno=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1973d9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=VBaN407hCo44CEvtK8YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On Wed, 9 Dec 2026 16:00:17 +0100
Christian Borntraeger <borntraeger@de.ibm.com> wrote:

> Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> > A large region-3 entry (pud) might have stray bits where the segment
> > index is located, which is not a problem by itself, since hardware
> > ignores them.  
> 
> architecturally those bits are reserved, so in theory this could change
> in the future.
> Luckily this is now handled by patch4 now. So this patch is just defence
> in depth?

yes. I think there are other sources of stray bits.
 
This was the only place where we used the bits as-is without masking.
patch4 took care of the specific source of the stray bits that would
have ended up here, but in the future they might come from other places.

in general I'd like fix all possible sources of stray bits, but for now
I want to make sure we don't get any surprises

> 
> > 
> > The problem arises in dat_split_crste(), which assumes that there are
> > no stray bits. The stray bits were not cleared and could have ended up
> > overlapping the actual segment index of the split table.
> > 
> > Fix by clearing the segment index in dat_split_crste().
> > 
> > Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> > ---
> >   arch/s390/kvm/gmap/dat.c | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> > index aee22867309c..02bc874d004f 100644
> > --- a/arch/s390/kvm/gmap/dat.c
> > +++ b/arch/s390/kvm/gmap/dat.c
> > @@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
> >   		init = old;
> >   		init.h.tt--;
> >   		if (old.h.fc) {
> > +			init.val &= ~_SEGMENT_INDEX;
> >   			for (i = 0; i < _CRST_ENTRIES; i++)
> >   				table->crstes[i].val = init.val | i * HPAGE_SIZE;
> >   		} else {  
> 

