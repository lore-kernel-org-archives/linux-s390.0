Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999541;
	b=dgQLlBvFS4/Yh+vvqVCA7IAPtwNJrJbRA6ss2TZWNphmi8PXYLFEvmyiQdmdQvVqu/VM
	 N7Q6yO1iqiqN1TbGIjJbhWrtPCkkaMuSN+c4XQiOcYFTX05CX52bTY7aN5vyoCDQ2/dAi
	 POXpCq6xoL/b63aXkI3ODqEW8k2Bu+l5DrLHSJyJovnNPcutRtX3xi5+TLl3SN8YvquOf
	 jvIpRMySAoqvoe+BBfzX5KkkV1NzWFvqvIQgMcHL9cuTxWoZSXuq90gLw0ObJEJp+91Vn
	 Qd6Sm+sT+/0CvENqptgWuoCocTjx85LyyVnIL0WtCmwvGHIV/Mju1XW8dyzoBeMPWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TPSnqTLXtn94zY9C5L08n7bZUVHvjkGwpG5HVYUbX8Q=;
	b=a2NCmUJcLWO0/os5hii+v+sySYsNgeErOHoYUvwBsT3tr2xQM0gU4gHWraPWbHkeD2o9
	 C9soPvKNMBVJw9xYGkm6mYYCiLbDdlK0/rXuXo0s8KZbhIzE/8JdO29TEYzQ+mywcwOg2
	 Xf1qOx7saUfgh/v/iDcq0y6uAkiUHehz5JqZv+0B8L3zokH12UYIRCkApDRKnp7Xo/xxW
	 R1cl6kpahW/zC6zvnwUAtx8AT+/UMGPcjgy97kRfDN/5eiMpbAUiIjaKtfMmeimRcg07s
	 qxZqhjryZvp36Y/kuzFwsPzPXl+aGHoqg+ooYp26G9+gGsFp0lUj4sVPopDWu7g9wWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nzNG2I1o;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A600B606A31A;
	Fri, 11 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A600B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nzNG2I1o
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90F6w925484;
	Fri, 11 Dec 2026 14:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TPSnqT
	LXtn94zY9C5L08n7bZUVHvjkGwpG5HVYUbX8Q=; b=nzNG2I1ovl+F6lVO9PRFRm
	k8Mg2XqdNABSkkhKXGP9tlEhn6MDkqjTTo7mM1E2HrYV+vx1Adeb5H64uY+c9vof
	eINNAr2eyuNx3DHe7XL2SXbPJ5Gd5QvYrL4ifFiA5NNwIzJzEUn7tdGiZ//Cs4zS
	xffgMghXigg63YpPQKLbDeorhiSyLvnH/HblveUKR7MOwhfPFH9ho0GTBY60n3RH
	2nP/8zJgiyqPoQKdfV4Yx9c2yiKrU/1yPB7RstUwEPXozJaRNAIK3h+6YZ4e32gh
	sVPzpNaw1JTSWFjLfOrfLCHsphJXcvqWIbCH5VYnu/TZXtpctgmu/ozdQe2CrJpg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uubgh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:32:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDxLOb147300;
	Fri, 11 Dec 2026 14:32:17 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxnp6e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:32:17 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEVMgM12321422
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:31:22 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9923958067;
	Fri, 11 Dec 2026 14:32:15 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CE8F58065;
	Fri, 11 Dec 2026 14:32:13 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:32:13 +0000 (GMT)
Date: Fri, 11 Dec 2026 15:32:10 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, david@kernel.org,
        frankja@linux.ibm.com, borntraeger@de.ibm.com, nrb@linux.ibm.com,
        gra@linux.ibm.com, schlameuss@linux.ibm.com
Subject: Re: [PATCH v1 7/7] KVM: s390: Fix noinstr for sie64a()
Message-ID: <20261211153210.4251af35@p-imbrenda>
In-Reply-To: <20261211132936.1087845-B-seiden@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
	<20261210165233.277957-8-imbrenda@linux.ibm.com>
	<20261211132936.1087845-B-seiden@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX96b/bDfsX9KH
 WK0kuWQt4OFij/3df0zPQYv0UfXDomG2agJdGctA3SBEucD3g7nGJ/XpmKAHy68WodEjVRDeXbQ
 KckGpVkY/dNL/scmyLm3gQwqQK5VJ8SX+auucQhNi9kqS93zls94Oy5iqPtV4d6MJxTq+TnmE0b
 CQu9iboptIIyj/fTFeDjPQmFhcaTndgbxJHDNEgoLyUvmsjJQHWQZmr0HLYHf/P7eNbfYGuJi5Q
 ZqHNSV9El2jf51vjj5pGTOnZC08YydqpsXc/Ly/fk9EAZsvrU1INNq1xUC+NTA1f8XAnkTQxytd
 J83wxystij/yH8ZjW9ek/yFwvelNOel8FAIljb5p++CZQvORLx/qT9tEYAeMGiZINrb4ymvA81D
 hm6ZjiDki9hNmuIAHKygzVXlZz2HhcADMzu0SwAagOn9tILLCR4vMd79pe/TWco87ScS+S3B4br
 sN/STrHzZWzReW59yvw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c0971 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=FycjkzJxJlWtFuQT1vgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: 6e1wuox4XyWd9DPYWs5fOhKpH7cpSklo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX05ATR/hOPjq1
 1ZlU2tEItc9TWXGVF3Ub6+VuHWfiK4N1fs7Yn1b4QpIoif6G2HkpbYvOdlp0J8IEr3ka0eRLUaX
 A76XJfGIlgcn0ksX5E57FTFY37Y+Pxs=
X-Proofpoint-ORIG-GUID: 6e1wuox4XyWd9DPYWs5fOhKpH7cpSklo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On Fri, 11 Dec 2026 14:29:36 +0100
Steffen Eiden <seiden@linux.ibm.com> wrote:

> On Thu, Dec 10, 2026 at 05:52:33PM +0100, Claudio Imbrenda wrote:
> > The sie64a() wrapper for __sie64a() converts the virtual address of the
> > state description to a physical address using virt_to_phys(), and is
> > called by kvm_s390_enter_exit_sie(), which is marked noinstr.
> > 
> > But virt_to_phys() is not inline, is not marked noinstr, and calls
> > common code that is not marked noinstr.  
> 
> FWIW: If I read the code correctly the later is only the case for if 
> CONFIG_DEBUG_VIRTUAL=y

that is true

> 
> > 
> > Fix by passing the physical address to kvm_s390_enter_exit_sie() as
> > parameter, so it can be evaluated with instrumentation.
> > 
> > The wrapper is now useless and can be removed, since __sie64a() is now
> > called directly.
> > 
> > Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>  
> 
> Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> 
> > ---
> >  arch/s390/include/asm/kvm_host_s390.h | 7 +------
> >  arch/s390/kvm/s390/s390.c             | 7 ++++---
> >  arch/s390/kvm/s390/vsie.c             | 3 ++-
> >  3 files changed, 7 insertions(+), 10 deletions(-)
> > 
> > diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
> > index f7802600b3fb..c439bea102b1 100644
> > --- a/arch/s390/include/asm/kvm_host_s390.h
> > +++ b/arch/s390/include/asm/kvm_host_s390.h
> > @@ -696,17 +696,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
> >  int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
> >  	     unsigned long gasce);
> >  
> > -static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
> > -{
> > -	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
> > -}
> > -  
> 
> This would be a good time to rename the asm function to sie() (or sie64a
> if you really want to)

ehhh, maybe in in a bugfix patch :)

> 
> 	Steffen
> 

