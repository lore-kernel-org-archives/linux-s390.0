Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738166;
	b=Bv3HeR0TgRe1266HlpUboUTAxvdmNYC9wAvR7KnrgJcfgQo4sonefNvcS/eewwvUQcQN
	 PjAawd9+rFMJh1rEA4ZQ1lO/hYqyCfW49VLLMtoSnYbAXZ3Sm5byx18G5b1uovlrMSAVE
	 lar0RFnrnMS3Ug1PPqmuR0M4giSkeoAmrUXpRVQ2XF1fj75Qb7mR3e9P+zueN63upj4GM
	 b1F7kch3ebQEhd4JoIqojGf/sUxgXdhtaUw6RoRO4aBPlLTULnTv6y3tT7ZOg5VW7k7IX
	 s4Fdh7VRsEaZ+C/9LoLICElhp2qEh4DZt/VOzAQLywiQAH4knmdOqulI23PDnJnfLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NhLbplxovrlW8nIfcgzbXDtec9Nsc8KSHT++1abHspA=;
	b=EHsgcNzfqF7X0A8/Y/eq76JLijscAy76u+oGI7gzxR6DXx9RPIN/w0qUh6z8bwJIPu6t
	 BjVAUKtycee51uzf+cEdBSdzqNrLaA+/9yvkKM1BIG0rPq1OMqWZdXfvstPJbuX9NVj1H
	 /IfD1dc9CvgVQa93QaUxb/UAaBhzHAfSG8iNVODQg00NQfgIoBY2emSzJ9wW1QmIfmBOx
	 4/RxHQVR02gyH92tku4/LETo/zmOkaXo92HChT8NpQpbmknQxcjN7h+9kJFqb0hAkmUor
	 U4FBuZJYwSnuVysE8gTEdiOnbf+4jJVA4a0BdFMJJmqamWggxfkkExE++TJBnrZRapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h16fhfJo;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C20606A68F;
	Tue,  8 Dec 2026 13:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C20606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h16fhfJo
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEwP848658;
	Tue, 8 Dec 2026 13:56:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NhLbpl
	xovrlW8nIfcgzbXDtec9Nsc8KSHT++1abHspA=; b=h16fhfJo96awbOmUhY45+M
	2ZwfQrAMhj4y8T1ojo8uP6bCNvmECg6h9sTEVCPcATlEwbyFACc0ZkddEM9V5JiW
	6RiX3UQk7LQS/7CG/1s4DpFBBEUcltTzXnhpIsnZRZCu0p0zgR53V/v+2Z8h+HeI
	aOttnafWsakda+sV25XUN5Z/ea5rTb2xu4MVuxVF2O8lUPfIhMNy15id5QFYuYUm
	rCiPZjEZBFJnKSewVCEegLkBmp2yi/M3z8Dd124ZtUYqsetLWCJQya7HLilTgLJh
	ODWMifn5E6tZt/a7xiKEQg5d+wfakjOQtloopy76sXbupfSIMhS91Z8Nh8ciYhRA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uanh8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:56:05 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYM2G4160099;
	Tue, 8 Dec 2026 13:56:04 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6ghbg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:56:04 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Du2Fm459308
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:56:03 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 984EB58060;
	Tue,  8 Dec 2026 13:56:02 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 762DE58062;
	Tue,  8 Dec 2026 13:56:00 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 13:56:00 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:55:57 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Grapentin <gra@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH 02/10] s390/sae: Add sae_entry and sae_exit symbols
Message-ID: <20261208135557.248477-A-seiden@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-2-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249793@kernel.org>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-249793@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXyFCj8aF+2mdV
 A30wLOun2T2vSjeNq3zaLZMPkhJBkMhziS7gWl/7ntTV2afcnGwJiD8a6l4kOj/KXsO8dfcy1cg
 TXUonpAOach84ThFDXnY6nStGRG3HneTV6QcBX/RoTeCGePBBD+PS+Aj63uIMBYY9GkDfvccPK/
 Lvr1MH9T00UKp8grrqySQpUIiiJRfcPM89xU4r2aBETl1U8srfHxmk/egFjIqH4Juw7ju4Ls2+T
 icVe5Z2r/2weAWWCh9Gu7PtU41IpFvehpzjUKHebSzProGy8TKSUYX7IVSRYTQ1XOcY4pSszv/Z
 GsIpOXkWBKqKvrT/uOpnU2tYkSTKmi1yQJzqyo4tKob/dN9xiYy0yxw1TRzwDnBYjvRGZ/6nz77
 WqEyzVREavqUZsH5zfhQQx0zRa05/0pFHBQZNzqvp//K7qv/SUWdZSG990TSA0E1N2xqFi42arI
 uD2S3L7786iwFFBiD3A==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b180c75 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=4ANxTvZMMa-l8Xs5_BoA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 86DJtfh7RDNgn4YLJZvkahPkDRdzQo-O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX1Kj4zvGZ1r3X
 mit+aqOeQr39mPT7Lv91oNbPrNhTHyzRAmQZHDvzSmNqEDVozyVUykYuKCySYW4AqPsYvqH2ofH
 0EiPda8DbWXipexxE4fyJwCRXTYTiDM=
X-Proofpoint-ORIG-GUID: 86DJtfh7RDNgn4YLJZvkahPkDRdzQo-O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Fri, Dec 04, 2026 at 12:30:49PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: s390: instrumentable virt_to_phys() in noinstr
>   arm_vcpu_enter_exit()
> --
> 
> commit 155c5874ac9bbb93ac7fc196ae66f83afc0d9d94
> Author: Steffen Eiden <seiden@linux.ibm.com>
> 
> s390/sae: Add sae_entry and sae_exit symbols
> 
> This commit adds sae_entry and sae_exit boundary labels around the SAE
> instruction in entry.S, exports sae_exit, and moves the sie_exit declaration
> alongside sae_exit in asm/kvm_host.h.
> 
> > diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
> > index 14dea207b30e8..8ef6fc13fc08c 100644
> > --- a/arch/s390/kernel/entry.S
> > +++ b/arch/s390/kernel/entry.S
> > @@ -258,10 +258,12 @@ SYM_FUNC_START(sae)
> >  	stg	%r3,__SF_SAE_BLOCK(%r15)	# save sae block for perf
> >  	stg	%r4,__SF_SAE_VCPU(%r15)		# save vcpu ptr for interrupt handling
> >  	stosm	__SF_SAE_IRQ(%r15),0x03
> > +SYM_INNER_LABEL(sae_entry, SYM_L_LOCAL)
> >  	.insn	rre,0xb9a50000,%r2,0		# Start Arm Execution
> 
> [Severity: Low]
> Can calling virt_to_phys(sae_block) inside noinstr arm_vcpu_enter_exit()
> violate the non-instrumentable guest-entry window under CONFIG_DEBUG_VIRTUAL?


Same,  like on PATCH 1, Same like on SIE, If anything then this is a
preexisting issue (in SIE).

	Steffen


> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com?part=2
