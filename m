Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826783;
	b=PKTKgGI3ZdziE8ktH9ie6P6E51s8Z5ib1GS/ZFKk7So6IQSLuInBgoOCkVsoqGxStKSm
	 vIqJi8swaqD2yr1Zp4n64Hrlu0cL2Unn9QGZl4l0njKBCCzuKYh80TsSlbl7ijTrLfcms
	 jYpFuBCDDcXI+yhvvoZ34RJErgtj3ptZyvgTpDe50TIvAJ9t530oCEUtf204esltTUHu0
	 rPQg+2VtZ1WWrR3RbHot7soEj7JsVUvEp8oTk0qejohrBduFLqkTcXkk6y698e5X+LDJW
	 eWMq8vzE0gQ2Tz/L5ZwerVP7lbsDN4iy4IJAYZKMGT0RBE4n9UCI1MnphilVaqAn0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kpAiTPUox610YL5vKbnjm6QW7ViBrS6YBDuT4BmEXmY=;
	b=QZxQTA3raZxKGew7qLQUNsBh/jhwkVBAIVY4NE/2yD65sw/kvCDA3Fq2J27ReqMiDY/0
	 GqhI6dCeo/1UjEVXEclQhWWGGNVsV8jMMJs+4Hak8Y7z4uyKETjm7uQ0MHmCjTq5ggRDF
	 y1j+nkBRmQKZEATtGCbojMO4Xj+uKy2gTdQxAn76bWyJ/r9Qkr4aET/LylmiIOhEuW6em
	 boJTLEF3zn533idcv5/A+JVzXboAKxPfBid39ixZjCrhYYf1l7SOiY4pSMIag7BXE2SOt
	 g7szXnX2zM18sQf2cn6BJNqJ5H/OvvJ+HXIMq8psiYs/JNNQ/57HrDmxULBBnRGTjXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HfzGzAgq;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74361606A334;
	Wed,  9 Dec 2026 14:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74361606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HfzGzAgq
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AULkX3503041;
	Wed, 9 Dec 2026 14:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=kpAiTP
	Uox610YL5vKbnjm6QW7ViBrS6YBDuT4BmEXmY=; b=HfzGzAgqh0l/TQqYjnSADa
	le5KqmYoy7XAe7AlxkSP2zyq+Qwm8mQbEd0uLhSpc2+8Jwi+FBRs+orsZCgljrP+
	V3hubZyokIWLGJT6fftSRlt2ajaH5C3QJCLPW1Bqx1jnyWhfWp4O2zpBcWkcubqo
	8Tp+ochpySYjgAp3El7PaDvEvKoyKckdu3Gt6pKZ2rk9H+Bf0h8a1FmNNRJkaFdn
	cIHm5pF+R841clDkOYEcuREFi+teTholVmNe3wvPB6UKWUvzKkelmiGNH2Z5B+Ly
	UK8vZDqR+ILn1qqaIXOsv8d55JTtDY4EjEMtgZ0mkJCW7ssHFXTOZhrrXB4VNxoA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab442xg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:33:00 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYExi656542;
	Wed, 9 Dec 2026 14:33:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69qag-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:33:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EWwit16843414
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:32:58 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 45C0B5805D;
	Wed,  9 Dec 2026 14:32:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C348858066;
	Wed,  9 Dec 2026 14:32:56 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:32:56 +0000 (GMT)
Date: Wed, 9 Dec 2026 15:32:54 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@de.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: Re: [PATCH v3 2/5] KVM: s390: Fix race in handle_essa()
Message-ID: <20261209153254.27630038@p-imbrenda>
In-Reply-To: <64d48b8c-9b0a-4b84-bbb3-a19b4d03c069@de.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
	<20261207170946.56593-3-imbrenda@linux.ibm.com>
	<64d48b8c-9b0a-4b84-bbb3-a19b4d03c069@de.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2ExKPB/v0rFU
 79zOvio6wvTy52XriUeJChOWkgVUyXlAM+GruSmcVkiusQ8UCLbIHvDBvw3quaiDELw9SBMjChB
 MsO4oyDVu63Flgcmw6YpgMjqMF5VeLrl89v+RJlAqVALxfgMuOdSkg/GdZJzsP3hj1GN7cvUpm8
 Nv8oqE+5tIT9YSCMtGniRBHB+rknhv2b9HsibX9b9XYBCxb7Be2LnCeO3wLiOnnUVz0FxfNH+5t
 nX8zw1ycZzyTD0xwn/Hw75EgDVEpy5sqXjjCp45PUSrm45Baw09xva2coCYUw51MUGphnnSIbFc
 31ieVKeJLia3rcigZ73EOTl3nbxjnmEaRf2tNfHQ4h8tuSNECBp1pQ9Vyb+Yaetej5N4jUfxN2I
 Yzdfbn6dcc0+cY3oC96FRR6h1mCZqDDlJItKJQ0hT+L0YE/iNJk2MMMjqBjh9k01mGeZD9IWR+w
 Yc7qGX0GPcytvVoKDPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX7RoGTOjnK8hC
 G/u8UtF5rZsMPLvzb5sukQ5+Xdd9tLFDXsKGdkvZmgUdWXoREggDDqK71ah4S9GUSI05jd6QwbE
 WJm6/e34GHsCFI9Ry4CEdOgs5X0fK7s=
X-Proofpoint-GUID: 6yt4LZphKTD7KRC8l-P6bcAc9Fx-RUQN
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b19669d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=3dOxIiZys1vPYuYhcF4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 6yt4LZphKTD7KRC8l-P6bcAc9Fx-RUQN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On Wed, 9 Dec 2026 15:23:24 +0100
Christian Borntraeger <borntraeger@de.ibm.com> wrote:

> Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> > The check for migration mode was performed without locks. This can
> > obviously lead to races.
> > 
> > Fix the races by checking for migration mode again after taking the
> > appropriate lock.
> > 
> > Fixes: 6cfd47f91f6a ("KVM: s390: Fix cmma dirty tracking")
> > Cc: stable@vger.kernel.org # depends on "KVM: s390: Small miscellaneous CMMA fixes"
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> > ---
> >   arch/s390/kvm/s390/priv.c | 34 ++++++++++++++++++----------------
> >   1 file changed, 18 insertions(+), 16 deletions(-)
> > 
> > diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
> > index 4b590c09240c..4bde27555a87 100644
> > --- a/arch/s390/kvm/s390/priv.c
> > +++ b/arch/s390/kvm/s390/priv.c
> > @@ -1240,31 +1240,33 @@ static int handle_essa(struct kvm_vcpu *vcpu)
> >   						: ESSA_SET_STABLE_IF_RESIDENT))
> >   		return kvm_s390_inject_program_int(vcpu, PGM_SPECIFICATION);
> >   
> > +	if (!uses_cmm(vcpu->arch.gmap))
> > +		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
> > +
> > +	/* Racy best-effort check, needs to be checked again properly with the lock */
> >   	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
> >   		/*
> >   		 * CMMA is enabled in the KVM settings, but is disabled in
> > -		 * the SIE block and in the gmap, and we are not doing a
> > -		 * migration. Enable CMMA in the gmap.
> > -		 */
> > -		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
> > -		/*
> > -		 * If we are here, we are supposed to have CMMA enabled in
> > -		 * the SIE block. Enabling CMMA works on a per-CPU basis,
> > -		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
> > -		 * It's possible that the gmap flag is enabled and the
> > -		 * SIE flag is not, so we set the flag always; if it was
> > -		 * already set, nothing changes, otherwise we enable it
> > -		 * on this CPU too.
> > +		 * the SIE block. Enable CMMA in the SIE block if not in
> > +		 * migration mode. In case of races, the ECB2_CMMA bit will
> > +		 * be cleared again when KVM_REQ_START_MIGRATION is
> > +		 * processed, before entering SIE again.
> >   		 */
> > -		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
> > +		if (!(vcpu->arch.sie_block->ecb2 & ECB2_CMMA))
> > +			vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
> > +  
> 
> 
> The if is not strictly necessary?
> In any case
> Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

true, it's a leftover from a previous version where I did more
(useless) stuff in the body of the if

feel free to remove the if when picking
