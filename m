Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948679;
	b=3qRNVkwhKudm4Q+w5vgCN2ZDv1CSvORpdu455Fk1c0Dzf8TyeON+YHmRp3zdjMdH/YtX
	 GEzJocMCzjESiDzeICFOEatLMwDFTvCAHNqi6Jxg0L+mhsJJ3lHJsYiMcvnfzS3PlVO6d
	 RRv8cFUiO0sczfunK4X1sDS6cQzriak3NHHQjQ4tCIYzFlUA5IJ+9Aa3CY+sOwhsKK68n
	 DczS8y+czVKsE12m5y6LUizh/PW+FFmTnuYgfnVhoiDM+8rivOjXw6uDqiSyFjHVStd1V
	 FQo1yYxylljQzgLjDde3w0ejw43IPAVeGejpEnlzjpjkQoaGkSHL/edIT0izzavflPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGFS3biDt03IOYU5nC8nznXxxyGxy67dI4j0+FUc0Dg=;
	b=lwPMh2U5arjGD5vH2bWclO62rcADdB3du0Pfq7KgGRWLC3ehUjJSH32tqkeqzwhC64e/
	 I6V7EYdenhw6qM4F+Jj/sdtKl+5yU+a5EpQoG7G57qRmv036zrheEnJHpUQesdkc6puB1
	 GD6zeOYET2RbmSlyU3rwftCnaGl9BcNgocJ4nrIbF6TEKYm+VpUdJXJIIO68RnxIA5VJ2
	 gYKWY8p6bgD0tvWzchzIGWOoKWfKOI7KokHV35b2/uYlIWu9BuUiZ3Tr6RyG/Jyz6PAFj
	 Rzjb37LgUQNNVborl6Tbn03shdZjLhi37PwfiVh4X0tXC0jplJM0EtFgNTIbKdaDeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ewxAurZd;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F540606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 14:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F540606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ewxAurZd
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXPHp584755
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 14:11:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ZGFS3biDt03IOYU5nC8nznXxxyGxy6
	7dI4j0+FUc0Dg=; b=ewxAurZdefnnm3IhNwv+B12Bbo8+Gm/4EjnDx5pZYtVugy
	Tg/WKAy1XTbXBBGricuygulNYRDll/CZomlIb1Vus7rU24siZsWF7+2WGERu7unC
	b+igQcMwuzZYcdrPTtju/zJ/627Q520GRM5jmHlatpMlR1I9KThi6RzCnhGBqQIK
	mKgJr+K0jInaZOzeYBOkxtZOIqdT0sZeMQoK5vgtKQgLWYn8gTA1EGGTDQ23eWG0
	qrMBKMKePS1Ik82SjgXX1NBb5IXfA+n9bAut6a4KGJIYaCUKL8tM8qeLq3Ht2IBg
	UBl7FiRy4DnQDCWT+dVTXczzx6MRmm8WnFhy8Rug==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjjuj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 14:11:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYPFr716336
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 14:11:17 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtg5j1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 14:11:17 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMEBGn810289874
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 14:11:16 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15F0358054;
	Tue, 22 Dec 2026 14:11:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B82BE5805C;
	Tue, 22 Dec 2026 14:11:14 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.76.98])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue, 22 Dec 2026 14:11:14 +0000 (GMT)
Date: Tue, 22 Dec 2026 15:11:11 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>
Subject: Re: [PATCH v2] s390: Get rid of Makefile.postlink
Message-ID: <4856cd09-dfde-4261-a244-2336c33aa081-agordeev@linux.ibm.com>
References: <20261222073836.4104818-2-jremus@linux.ibm.com>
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
In-Reply-To: <20261222073836.4104818-2-jremus@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a8506 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=bWedo40GwDBhIaqBpLoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: xEhUzxN3uNZFKiUJgbQJiBpNgON7OPQV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfXwM55kMrEvm7H
 5MmpFw2h3TRoGxS+65prBnWVqbmNfetS0b/pSuXWrgedRoRRAWkJdbEOYbqwduq50Vn8UpOsEhi
 X+d0uYZONST6clmFbBbmnkICnFKrCy8OWSBMxUOVdf1s3JbRYisDnG5yLUNpDMDAu8OsHlS1ahV
 RhWJ5XkLQ1PcB1SZKhGfaQG7aQSOPhwNy41WutGWphWLkvRpMKLWTPfywi87V3W+dFX8P7F1SGj
 S++f5rQVNrdO40sVNGqIQIbV5KFesXR7z57Ur2LiIU9ZXXDC0Flz7g3hro6A5YPVaj/2y9HIlDU
 ykeMrBazIRUzPoheiE+gDrz49evRQTIPFdAD5hYBdOfjRacIRmpKKcd/UJc4SsrUYqsGFy85T/a
 e14LlYetOHIRNjNgcVNfBxaNvmFCyJsPNBW7PWyU+65dElb3h5hpsusJNEPx2sxbtoipjk4qWi+
 fYMjSrM0eluIJWJf+hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfXzOryS9W3rJAu
 L/lMxJLr7ZdTYnQ0ODry5FqVNfC16ceUKXZol6iJtirPXEeYDWGaQK9Sb47YzGvDJIF/d4OVDKc
 FvM4ueryKJJntQNnwy+VuwCZvnqPHrs=
X-Proofpoint-GUID: xEhUzxN3uNZFKiUJgbQJiBpNgON7OPQV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220039

On Tue, Dec 22, 2026 at 08:38:37AM +0100, Jens Remus wrote:
> Port and adapt Ard Biesheuvel's x86 commit e6a03a666995 ("x86: Get rid
> of Makefile.postlink") to s390.  Following is his original commit
> message with minor adjustments for s390:
> 
> Instead of generating the relocs.S file (needed by the decompressor
> build to construct the KASLR relocation tables) as a vmlinux postlink
> step, which is dubious because it depends on data that is stripped
> from vmlinux before the build completes, generate it from
> vmlinux.unstripped, which has been introduced specifically for this
> purpose [with commit ac4f06789b4f ("kbuild: Create intermediate vmlinux
> build with relocations preserved")].
> 
> This ensures that each artifact is rebuilt as needed, rather than as a
> side effect of another build rule.
> 
> This reverts the build rule changes of commit 57216cc985b3 ("s390/build:
> Avoid relocation information in final vmlinux") while retaining its goal
> of stripping relocations from vmlinux, which is now handled by
> vmlinux.unstripped -> vmlinux.
> 
> Signed-off-by: Jens Remus <jremus@linux.ibm.com>
> ---
...
>  arch/s390/Makefile.postlink | 32 --------------------------------
>  arch/s390/boot/Makefile     |  9 ++++++---
>  2 files changed, 6 insertions(+), 35 deletions(-)
>  delete mode 100644 arch/s390/Makefile.postlink
> 
> diff --git a/arch/s390/Makefile.postlink b/arch/s390/Makefile.postlink
> deleted file mode 100644
> index c2b737500a91..000000000000
> --- a/arch/s390/Makefile.postlink
> +++ /dev/null
> @@ -1,32 +0,0 @@
> -# SPDX-License-Identifier: GPL-2.0
> -# ===========================================================================
> -# Post-link s390 pass
> -# ===========================================================================
> -#
> -# 1. Separate relocations from vmlinux into relocs.S.
> -# 2. Strip relocations from vmlinux.
> -
> -PHONY := __archpost
> -__archpost:
> -
> --include include/config/auto.conf
> -include $(srctree)/scripts/Kbuild.include
> -
> -CMD_RELOCS=arch/s390/tools/relocs
> -OUT_RELOCS = arch/s390/boot
> -quiet_cmd_relocs = RELOCS  $(OUT_RELOCS)/relocs.S
> -      cmd_relocs = \
> -	mkdir -p $(OUT_RELOCS); \
> -	$(CMD_RELOCS) $@ > $(OUT_RELOCS)/relocs.S
> -
> -vmlinux.unstripped: FORCE
> -	$(call cmd,relocs)
> -
> -clean:
> -	@rm -f $(OUT_RELOCS)/relocs.S
> -
> -PHONY += FORCE clean
> -
> -FORCE:
> -
> -.PHONY: $(PHONY)
> diff --git a/arch/s390/boot/Makefile b/arch/s390/boot/Makefile
> index e8e43ae80dd5..52f0c0281651 100644
> --- a/arch/s390/boot/Makefile
> +++ b/arch/s390/boot/Makefile
> @@ -104,9 +104,12 @@ OBJCOPYFLAGS_vmlinux.bin := -O binary --remove-section=.comment --remove-section
>  $(obj)/vmlinux.bin: vmlinux FORCE
>  	$(call if_changed,objcopy)
>  
> -# relocs.S is created by the vmlinux postlink step.
> -$(obj)/relocs.S: vmlinux
> -	@true
> +CMD_RELOCS=arch/s390/tools/relocs
> +quiet_cmd_relocs = RELOCS  $@
> +      cmd_relocs = $(CMD_RELOCS) $< > $@
   ^^^^^^

Changed to \t and ...

> +
> +$(obj)/relocs.S: vmlinux.unstripped FORCE
> +	$(call if_changed,relocs)
>  
>  suffix-$(CONFIG_KERNEL_GZIP)  := .gz
>  suffix-$(CONFIG_KERNEL_BZIP2) := .bz2
> 
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> -- 

... applied.

Thanks!
