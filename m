Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373076;
	b=uLp1pQBIYHpdW7rmIlflUw7M7rPvHMTmnwKc3jY8Zy4W9y3BzAIdmSOJFTmhnsGXYjO6
	 yuSPrb3XSXLnYsgxrxrNCUojTWpoDTxK/1UDGaWCkSBnn1t6QiYpC+O4ZWTkJad9OtV++
	 OMZopLhOQ0qy0YC1rYsJlSGZqYpxs3cuNAXkBg8u8x6zdDQ0tCVgrCajIOKoTBj2MQKMp
	 TjiR5GC7PS7NElFnDCGxF7uRtBDWxgyACaDMhhKfI9UgCBD5jho0HK1mKWxRCcbY8IyJb
	 vSu5byG85DqW3EOc30GAt9QWEg7bmNt5oed0pAI/9USYzDCPt0Us84mCAzT6ZlwieXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZAfarVvUSWYtioqP3IlswdbCouAicv32HVTYmrDFgr4=;
	b=oA2iD78QhNlLtC37tfdnqsVGcyOICbpNlEVFqlwS+zlIt3V+hHIt4D+I4OapJobTTKt7
	 P18UPiSD57vSt9g37mMeP3XLans/RjbH9uWaHmfeDC246IFdjgdcCAqTpQbbOOEP6fAYP
	 2MdxkUwW0uDGbRVvxFKxPWLlxDgwrAdh6VJjt9unvSg+K0ZUepGZrMblGA7X1WQH95O/3
	 8yTEiIsVP5EGOFmnFaARgYodQ3w+VhSn+mrBlDy8Ne4g11+mTp5Qhx5OrxLhju0kyUDgn
	 x0OSFJw3av9KdBfbExOoP4Nu2ij6ct/NkCpbGw8ErWQqkQC9KWHrQ6Qf1OOJFKZmzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RKyjiSka;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3448E606A322;
	Fri,  4 Dec 2026 08:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3448E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RKyjiSka
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45YrR93834101;
	Fri, 4 Dec 2026 08:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ZAfarV
	vUSWYtioqP3IlswdbCouAicv32HVTYmrDFgr4=; b=RKyjiSka+Yu362rB1CfMG9
	g9VydK/h+nRZM1fD1Tm6UCMeEoic+hj0INnS/l9Ib8FTnmw5A0HZ4IC12wfEs9Dl
	lLPw/YR/iQeS2tK3edOiqb5MoUdQd8+pgQ9Scu+N7+T7RuuBjukE2eOWi/+oyMkt
	yDHIWDUDdP5PWcePclvFyiHSdrkhV+W2l3GJ+dp1ZoCxvEjBwq1mlNRex+IgZWZF
	MKDFbaWReddQA1opaiZcdCMnxK/ou0zqnG/p/DGLr3fQHPX8Heoti/Lzx9a5kP99
	2ChaEfNre2ghdPl0biI9xw7TPsUSNHYwMpVFlGQff7WCuj2/JVxSQioNfihcHFLw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcrh9g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 08:30:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46Froh1249738;
	Fri, 4 Dec 2026 08:30:35 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1mdpu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 08:30:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B48UYSJ27722242
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 08:30:34 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5846958060;
	Fri,  4 Dec 2026 08:30:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABE6758055;
	Fri,  4 Dec 2026 08:30:19 +0000 (GMT)
Received: from [9.111.20.126] (unknown [9.111.20.126])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 08:30:19 +0000 (GMT)
Message-ID: <e971a0ed-1012-4bc8-bb21-360a6c5a5e4a@linux.ibm.com>
Date: Fri, 4 Dec 2026 09:30:18 +0100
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
Subject: Re: [PATCH 14/14] cpuidle/s390, cpu/hotplug: Update teardown callback
 to match its hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Michal Simek <michal.simek@amd.com>,
        Saeed Nowshadi <saeed.nowshadi@amd.com>,
        Tanmay Shah <tanmay.shah@amd.com>,
        Tejas Patel <tejas.patel@xilinx.com>,
        Rajan Vaja <rajan.vaja@xilinx.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
        Anup Patel <apatel@ventanamicro.com>,
        Conor Dooley <conor.dooley@microchip.com>,
        Caleb James DeLisle
 <cjd@cjdns.fr>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Thomas Gleixner <tglx@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Herve Codina <herve.codina@bootlin.com>,
        Chris Packham <chris.packham@alliedtelesis.co.nz>,
        Markus Stockhausen <markus.stockhausen@gmx.de>,
        Sander Vanheule <sander@svanheule.net>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Anup Patel
 <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Lukasz Luba
 <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
        Sumit Garg <sumit.garg@kernel.org>,
        Etienne Carriere <etienne.carriere@linaro.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Zqiang
 <qiang.zhang@windriver.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>,
        Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
        Mao Han <han_mao@c-sky.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
        linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
        coresight@lists.linaro.org, linux-leds@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
        linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
        Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
        Saurabh Sengar <ssengar@linux.microsoft.com>,
        Thara Gopinath <tgopinath@linux.microsoft.com>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-14-32e62361ce1d@csail.mit.edu>
Content-Language: en-US
From: Mete Durlu <meted@linux.ibm.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-14-32e62361ce1d@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: F-QW53u-jaUglxpHLNgYsi78MsCLM4aO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfX+B7UIYXl+8cY
 07LPTGS3qxRxOHTMVS8X4bFLMlvXyOyyIn0lGZahulqyHdhHhKvhrwMZkna09ii1f6rINkI6JwV
 3CbKkQiooCVOHjh6PCPvBTr0bSlMhov9OE7WeACA4CNQyF/JfzQo0I7F3poSAtwOmDuNNEoA0op
 hFQS3dvbh2ArvMzWQybLURcqmLXOTheyc7tf3AEDY4P81i4LmMvL4Z+cQGixRYDvCfAFbEfgRlT
 NCky0mQ056zRPLW+DGZpd79VUNWOfhN6j5kHIRCO8GSKVYIa+BviUOB2klwQ/97UTUCJH4iVc9J
 +6du1zmKvFr8kzrqUhmyHQwpQmlj/JXE1tJng7NE4v4tf/CXp3SVp8bfDsjMYgMBZbBAFaasyPx
 DWknifOvAdTvBuNjvhqwgmGNzG7NsM1WX+8mF/9dBUFoS9pNqMsv4xaBPPK+E4JPtVKZAjlf4De
 88EHz2fom/j5NiqQ9Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfX6/YpSlsXO00d
 MNDJnMQ0GCObr3vhzsJGyTe4P1BUqHRMG69D+0r2Z5Hl0ZiXu8UeROpOcFL6aKwZlqbJD2qwbnJ
 q2QveHfQgEL5TS/HmyzJ8NnNd/uCqRM=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b127a2c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=Q-ArD5_JQ_jLdoKUl0kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: F-QW53u-jaUglxpHLNgYsi78MsCLM4aO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040032

On 03/12/2026 20:16, Srivatsa S. Bhat (Microsoft) wrote:
> The s390 cpuidle teardown callback is registered at CPUHP_AP_ONLINE_DYN,
> which belongs to the ONLINE section. However, its dead suffix suggests
> that it runs in the PREPARE section on a control CPU, rather than in the
> ONLINE section on the hotplugged CPU.
> 
> Rename s390_cpuidle_cpu_dead() to s390_cpuidle_cpu_offline() to match
> the section where it runs.
> 
> No functional change intended.
> 
> Fixes: 01c162e27a05 ("s390/idle: Introduce cpuidle for s390")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
Thank you for the patch, feel free to pick my r-b.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
