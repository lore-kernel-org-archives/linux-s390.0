Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643503;
	b=axIDZYeuUIFWyIjMphuXX/qq2blP6hXlKh900krsqZNEm0NRCDBVwL+zCuBNVvjKODHv
	 Cmdsl6kq0eZScllO4wNYaYcqHc6ZuUGzcAu63xya1nimupEqQfaZxVRfvJk7O4GoaOe4u
	 mNG1/hi3DxjMi8A9JXvjs/ZYrnsiuqSXwvT2hwDU2tico9OdYzvLT1LuhMXYgIBif0N4O
	 jdeUS9A/FYBNFvxMJz/i6mHyGcXHy14dJ/cXH2sgSVFwhRsk10AROpQ+qa+vzHWPL/kne
	 +yhvytTPPGokkyPzIKp2ANJEsHRqrdx7fKzJlY3rDaQ/mVHOMJcnDNlbsIycfFFhNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R9Vtd/jtfs6aD7JQafRXfWZ8W4ZKlUaRV6aHUWEc7Bc=;
	b=44P4Ooe0aUGexKu2K5Fg0hJ3iEP73HW4EIwWXpJJ1WxbwWAYyoTGzovAAJAlYeqSf2e6
	 KynheW+1BHNbBuoaOibscKd6eZGl0EKHiLL0SmmSUfpLywfrnbt8iOdCeRX5Be3O/PnqE
	 3ulI4xRgHgHYj1u2xKamjlVD867LvcqYXsl7LdVwvzBKDYmXv3Jy7pcWgONmFMquwX2cI
	 PPHL2eb5KmQDXG6YGn+apzsKblbNAFhwJyOrbFa75l0QAbyvFy/rLzIOwMQv1soM8P3Uq
	 Qti3rtWeDS29SSKEzLKMs1IKXOB52NV2q2w2ONgaj8xi5kkhhMWW/8b0dqNoXlV/9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ypz51+nY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8449D606A31D;
	Mon,  7 Dec 2026 11:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8449D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ypz51+nY
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUDXV266167;
	Mon, 7 Dec 2026 11:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=R9Vtd/
	jtfs6aD7JQafRXfWZ8W4ZKlUaRV6aHUWEc7Bc=; b=Ypz51+nYqANRQsjHFSLdpQ
	L3K/TtLwVHrDYiBoPIibttq04yj2oO2/YEvJcXoDy1ZIBdencgiZmn5hFWggPHs5
	AjrhJk0aUB9+zZVLWeGQzxlLGqt5+kE06D/CFaug2IEUW04KGlFJj9XocfT2j/xt
	rVwiRWNFVindJ7GfzpKd7Wy/MFYrcKuFHUlc0fP19YCKOBG5F9KZ1FcSt6Ss6kqF
	8l4rdIoZ9um/tlsrWK4c+/QPWfEE8k4TI9qKZYOpKOli/LBW7Fl0ygxqvU4Zjp5D
	sRR4a9c2H/wq3PBlhNPoeUk4UY69MxReejGGq6017mDmNdMoOloWET4wy6Zn516Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qgfdq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:38:20 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYOu02278362;
	Mon, 7 Dec 2026 11:38:19 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpn1b7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:38:19 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BcIXp25494040
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:38:18 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1DE2A5805D;
	Mon,  7 Dec 2026 11:38:18 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4BEC258057;
	Mon,  7 Dec 2026 11:38:15 +0000 (GMT)
Received: from [9.43.48.50] (unknown [9.43.48.50])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:38:14 +0000 (GMT)
Message-ID: <fc13d073-b829-4473-a982-8e99d8a74158@linux.ibm.com>
Date: Mon, 7 Dec 2026 17:08:13 +0530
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
Subject: Re: [PATCH v3] module: drain external refs before freeing a
 failed-init module
To: sashiko-reviews@lists.linux.dev
Cc: linux-modules@vger.kernel.org, linux-s390@vger.kernel.org,
        Petr Pavlu <petr.pavlu@suse.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261204104104.1711861-1-mjambigi@linux.ibm.com>
 <sashiko-outbox-249652@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <sashiko-outbox-249652@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: MfL2fkPAkGJ0YHAyAaY-XSEAdn6BaAr8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX7VjscV5JV319
 nzDYghT+RujIE2rO5cqW6nCYOtdkRyglCpgau8gSOELLiEFXxXs76jXELK+2IdScerFcQTpHRdv
 8RIoUxKiPNSl+IjDX113OI4rSVpjqRTfNs+c09nYD6HYnXMnfTSdV3kFlovXkZr5y12mCOXgAyy
 5x2b8nVjAkREAGlQuFjVyRWwWMF4z92Ae+0sAAUrF/fX7Z0bmJYMWIzCARbu8TAiuLQVCvfRzSx
 LK48qSg7q5TPu4Ai43mffpJ/calW9NuPN6bkWDB6tvL26iDIfJhmfnVKAxvO45/CjG6mDAZsplJ
 WVOt5pxOebPRddrpEXhf1TIeKHQ1Y61ktXlFEVZdwUGrl0TSRRYdKNPy4ZqZhedit/Wv94DrjFx
 igKQaMIjLDKf05Mb/4PUy/bnYLWvFlFQg0nqirV4Sm5K/ieml24LQhl0ecMxCGTti0A+Q3sUqsL
 nETRFRnrzsoRBvMW3fg==
X-Proofpoint-ORIG-GUID: MfL2fkPAkGJ0YHAyAaY-XSEAdn6BaAr8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXyOXa2a/G9PuD
 4gTets5GwwwfcbzfiNPAkFGijfm3GJWSjzvIBoTxARtVJvPccHTQX9+wdMfXCNHp//noY7d0T8V
 Kz61XZbcAabfzgFLV5B5Td7RjoPMZvU=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b169aac cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=dhyOJdAtit2nnATYoLcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035



On 04/12/26 4:32 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] module: non-freezable fixed msleep(20) drain loop in
>   do_init_module()
> - [Medium] module: premature idempotent_complete() before drain check
>   and free_module()
> - [Medium] module: atomic_sub_return() underflow re-enables
>   try_module_get()
> - [Medium] module: missing acquire ordering in do_init_module() refcnt
>   drain loop

Thanks for the review. I accept all four points; they are fixed in v4,
which follows this reply:

1) The drain now sleeps with TASK_IDLE | TASK_FREEZABLE via
schedule_timeout() and polls once a second, so it no longer blocks
suspend/hibernation, contributes to loadavg, or wakes at 50 Hz.
2) idempotent_complete() is called only inside the drain branch, before
the wait. Zero-reference failures and CONFIG_MODULE_UNLOAD=n keep the
previous post-free_module() ordering.
3) The base reference is dropped with atomic_dec_if_positive(), so a
buggy over-put leaves the count at zero instead of -1 and cannot
re-enable atomic_inc_not_zero() in try_module_get().
4) The drain reads refcnt with atomic_read_acquire(), pairing with the
fully ordered module_put() before the GOING teardown.
