Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385780;
	b=auC8OASTfddr0ReZdNbH7SM1Jf0SlJBUcl1WlsuCQMCC4ck6bZDOq3NvNTUd9u9RUSl1
	 US7bk+6MJYwh9h9JdD94wfZ1NR1O1QnQxAxjUa7WGGLtFRb/P03VTB6KATU0FgVYn04xX
	 RGvPag5J5W92ZNnubuqAy/b2ZCDYPWbCMsP8Qf1OXh4vJyLWlhTN8EId+tdg11xHtcUQt
	 VtLTgAb/Un2Z08oeFv6Ik5jGrFue5N09RT3G+AxxOAtgPbPFLzAL+tTEI8QfeOgAKPbkY
	 z2nRYXV04hUslAHRnMb23/M131Ai9DYcrpkVBJNPkR8fKwYtR/VB3v1CyT1001a/1xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72OcevrIsAo6CKQZh+f+OaR+4rHgbl0bGFZvQL1I2Wo=;
	b=28xAnXfWbXjg4xTJQiUZ/du/7DOT9hrndsHb6pWBLYfBaFbT3AJCAfQ08+zcZSWGX+wg
	 JW7idTpW1xwDbp8PDbCmBjTO4ImBD6fGqcEbu5EuEQsbV2DVnq/7iuMOK21n6CEZr5Ik9
	 6GW3lR51+ni+zY7klvJ9BKU1nDJ7nRl+c1USw5FI4zGnZblsP2AxK/HFyUCMe+HLGCl9/
	 dZ93OHvTAjpTQeXJzoHIbHO8wuxzpsKv4cIQzvFj0FXckAvei1AzI/fEIZ/zWzf4n00Kq
	 6hGCVb6izHOEy2gcSxTWm4RApSefMeeudho5llnY2fMmEOJnQX9hfzzmoaFx78/ouWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hTXgdTpU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE9606A68B;
	Fri,  4 Dec 2026 12:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCE9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hTXgdTpU
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZC092009618;
	Fri, 4 Dec 2026 12:02:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=72OcevrIsAo6CKQZh+f+OaR+4rHgbl
	0bGFZvQL1I2Wo=; b=hTXgdTpUZSoQdcHGLzOsC/gVzilD3LDnRFsPBANlQ6JmTS
	0s0KjQtTPt4wKJwaIEtJhm9bsifgbT2lK4PCDcmcTFLluHqwh43TlMkdqMxPbzgY
	chKO1ZrcqClmUhxmEuHuWXqWU2fclA6NYRsAUegX5PbyIRn1/gMMNzBI5YXulCtO
	QC39e9yjE/Rnhmc4bNkkrJaplTOsLK2rl/HpyE89aTNbVvDCQ2bAhr13By6qN9rb
	tZSArIn7EgWIuZm1ZIvI+lxlHasrCmQ38TBIztu6IcxEaTf+weq8GtCauGYeETzD
	VccZXoaz06UF28cDVFL49mVqMcR/kQUdfArfarbg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgeseag-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJVDc890273;
	Fri, 4 Dec 2026 12:02:32 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9t52p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:02:31 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C2S0p43319638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:02:28 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 190B62004B;
	Fri,  4 Dec 2026 12:02:28 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F0782004D;
	Fri,  4 Dec 2026 12:02:27 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:02:27 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:02:25 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v4 11/25] s390: tools: Share arm64/kvm headers
Message-ID: <20261204120225.18582Bcc-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-11-a6318d18aab5@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-sysreg-v4-11-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX/QJudpjPF09+
 mxeQOJY+oK+Zw4PrAgi5vx1l3j6rd8ed7L/dm9BUjO9lNaXaWe2dIjIsd0wcJLDz+x9IsmIUQg/
 ZseYKOHBisugAHeuGiOhuv3WPW/8l/QyDOIAnpi1X53rlrUIyGfifa6p8kviIyQcy14ClXqSh/N
 hw0upd5lksOQ+6A/CFic49neQkR0yvypSs4pDSnT9jIDxaigM5NvA/+YUZsIsWyHip01ZqdCTHb
 x/GN9qw1p+GmkWEoXdKYvmVGv8uJOjwrOnPLeeCeKj9J1peOEbnnHI4g75dWtPu6aJQqDEeaH3F
 UukZcRiooeTXFl82tzguytxTApklmni1+nmZHhckQ5iRRoUTIixj6dcZpjAJwZ2bUkHKtigd0pH
 65tQ4l6XqVV3Fs/oCoCntVQWc3/rCVAsmOhWq4/OQtBYJZprf2YEaBOI3y2i3D3eiPRRwhxuuRG
 ndJI01/8cG/NRyH7hDQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12abd8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=lwSp_BoBMkkt-vd9VYYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: JRZLZ8NoyUeMu5NsFjD72YgFFn5L3W_f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX2P983n2X2qyn
 rhbEnopIbG5ND3cSE/gLGQ/j6dn/dMG+mkCgGPlTs5x8HkoUDWmZahSaxlMzLFLcpf0gXd2HOm0
 jMSnUCCxrMqjMG9DwegAH+VxFyEHOjU=
X-Proofpoint-ORIG-GUID: JRZLZ8NoyUeMu5NsFjD72YgFFn5L3W_f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040046

On Fri, Nov 27, 2026 at 03:22:14PM +0100, Steffen Eiden wrote:
> In addition to sharing headers in arch/arm64/include/{asm, uapi/asm}
> also allow to share headers in arch/arm64/kvm which provide local KVM
> definitions.
> 
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/tools/Makefile.arm64h | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)

Acked-by: Heiko Carstens <hca@linux.ibm.com>
