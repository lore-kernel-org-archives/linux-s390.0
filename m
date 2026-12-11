Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999803;
	b=m9K9T6wWubkOXHkzZRoVzAR4kXkj6LnbLPxnu7fTywfA27QBYmE9A3sP4DKtUeZWFEyL
	 ubdR2E1VJV2o30+rQLd3aT56eLn9iB9U7YjYycHi59pvDLNDlXzFPFUJlcjFcW65VCc8K
	 ScWOSZO3XqZlZLl8RtiM1yrtpByP5g8bMkCRkWjsVRPFizBWC0EVRsJQs7KomwnSBGE5z
	 wv40JsosHL3PcDmwhb9k/dpfJokYtIB2ODr30nnh8BWMDD6teegcFDCrxM5axzQGORxep
	 kQtjuzq3fB/wWh8xiaUp4FgoeW3XOfm4cr/Qi1VdD8Pj0AlAjSaFX8QACqnUDsncP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j1S6vz3mPaWYi25eHAwUx13kurfnb67jAU6r2+mOSHE=;
	b=x1igsbci7yrN2f/56bWK1p/3pKqLQRFRGxkVZGxuJkLu8MGa4N98TtdK7zwXwJ3eAnI7
	 mTPVzgnVnaJHwxYc5TDHuCA5+V6g8JNporWKSjpOlGEIlln1IyZyLAf7K885IWMJnGgAt
	 SyshytHqAEhMF5mcD3Eu/6Qv2gfBApJ80meyFi1NvDeb6sIEmw29Oepzg92a4D7NAOaIF
	 o9z9dOhhKU9MWWxjbxJpoK5T9pGqs9/7plLKB8qF6YNTxq96trmsdCqfEPJPCd5m/uGaO
	 xxwNCfe0B1w1Jz48xi/V/PczMkPfBvlONsXgI/Q4oTae5gXHJWzMjKG7WHfH5FLAeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V8W7B7Cn;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E012C606A325;
	Fri, 11 Dec 2026 14:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E012C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V8W7B7Cn
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90HZ2925780;
	Fri, 11 Dec 2026 14:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=j1S6vz
	3mPaWYi25eHAwUx13kurfnb67jAU6r2+mOSHE=; b=V8W7B7Cng9bzwrNB6wuG5S
	r+hnQLGfxAcr8J/H+RCPYVCs4c4WX5qLnJ4WAIpiqMQJQhtMLM4CyCazrtSXzznO
	xXwJwCIZRgz5slqf+bh73B8XCMLeHx+dwWpY2bFOATNQLrnPzp1gkB19BQxOCBW4
	FUy2/UCbawZO7XsDkwwT4MRPF72L9OLMvVf/rEyPfZ1jrnfxc1PU+O2j8D7haWbW
	9Ln+GSrTGOxwbOFav7oxjsBrIdStiW6xHz2aPdxdavQ7toBnBBqPyMotF7gQ1XkS
	t4YLjME3AapoiFVm4PyBAHrP2B49M+t57Pso8xoKdhx96BQgRkwhYjtdlMtm4gFg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uuc8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:36:38 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDujnp3318956;
	Fri, 11 Dec 2026 14:36:38 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb22d8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:36:38 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBEaai227460122
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:36:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 614AC5805C;
	Fri, 11 Dec 2026 14:36:36 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C39EC5805E;
	Fri, 11 Dec 2026 14:36:34 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 14:36:34 +0000 (GMT)
Date: Fri, 11 Dec 2026 15:36:32 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, david@kernel.org,
        borntraeger@de.ibm.com, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com, schlameuss@linux.ibm.com
Subject: Re: [PATCH v1 4/7] KVM: s390: Properly unmap prefixes when moving
 or deleting memslots
Message-ID: <20261211153632.30976047@p-imbrenda>
In-Reply-To: <20e586b9-302d-4799-ada9-f9999c68afaf@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
	<20261210165233.277957-5-imbrenda@linux.ibm.com>
	<20e586b9-302d-4799-ada9-f9999c68afaf@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX4Zgqvh8BSFpl
 rp1v9iVl7Iuh1nOAF4Cpyxrs/0J3kxd1tjxs/QQjH9JSbzqLfK/1mABNIyP4sd3PkGpl0FTAKNS
 McXGZRdds8abwN8y8RtMPgDkBAe4qCYAFWHKsAtKA5AyHkepnn1WZp4WqBKjSEqcitupVhzPUVv
 dDSx82M/QG10wKBAD1TIPm5KvSxT1AygZ2NOAO91ccAw/rvsEasl/qMvO9Xi+f/t/L9Eo1sTAUd
 TBPhceuRdu/4xM2S8vQXJAi5lXwylgGTSX5KzGQeBbQ/XtpDn50xXQEhLLpB9Octjmt/r557DUm
 z1PNEdffsMGQSTyB8bBl5ItJnOzJLeo7CQY4Cn3PnLcxSA3hQE7dGusXsMQYOpx5d+xqdgA7PcJ
 j/kyds8UDL9cX4C+q1DmKW8sPxIJNvKJZe3FkXZoOGF/S91dGX6zQnV4h81cgIu881yRzYdRAGs
 lNCEE8YbrbCjd+WyU6w==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c0a76 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=h4QJN5nWE1cTsE8pqfIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: WtZnCQ1VuGqNCcrVouxYbJAkIZuWI3GH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXym/qL3OnoUf9
 drCstRURJdu2L7yf8J8MkvU2WDyqCKIlbY1RHa1Jl7X7Ro9Lp7sYrX5FPlFzXDW2LzRe0uE5WgD
 NJgAl0NcHdwT3VAm53eCyc6DOY2Q/zw=
X-Proofpoint-ORIG-GUID: WtZnCQ1VuGqNCcrVouxYbJAkIZuWI3GH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On Fri, 11 Dec 2026 15:27:33 +0100
Janosch Frank <frankja@linux.ibm.com> wrote:

> On 12/10/26 5:52 PM, Claudio Imbrenda wrote:
> > When deleting or moving a memslot, stop all vCPUs whose prefixes are in  
> 
> "Force all VCPUs to exit with a prefix refresh request"

yeah, that would be a better wording

maybe it can be fixed when picking?

> 
> > the memslot being removed and force a prefix refresh. The refresh will
> > only happen after the new memslot is in place (for move), due to
> > kvm->mmu_lock being held in write mode.
> > 
> > Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> > Cc: stable@vger.kernel.org # arch/s390/kvm/kvm-s390.c before 7.3
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> > ---
> >   arch/s390/kvm/gmap/kvm_mmu.c | 2 ++
> >   1 file changed, 2 insertions(+)
> >   
> Are we safe if cpus are in VSIE?

yes
