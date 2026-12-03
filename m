Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290676;
	b=NmI+Mof7fcBpJJFaTjWHU+mbx0VBYBKAuDZR84TMEXqtyYH6nRk9GWg7e2x42cT53EqI
	 EIIlpWFU3ernYy6oAldX0Yjq3LmoKucugQBgCtjIpoWCgVnxb1UdSsVEkBYQJ3McyrHQU
	 /gYWnmNf0OkRq/Att6YWkCnFu8XdQcDpyMfIMNzYomcnw5ylKB4KJ7ByESHablkEnJblB
	 Pmw5kYP0ad1ehsie/HtsyLr4dY6YIV5CVe85kZ865nY+LmU69jRY+vLHMRPh4X7Tqnqn4
	 hsv2dIK+qKpXw88Uv/N/O41p/flL3RlWkGvpDOjp4EcmjhroXB8nfz3k4fvnQ5u3lWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxoOHUJjAmdWxadcmVSEPzaSDhlesqM8SA48GS6AaDU=;
	b=Y6948whxuIvwj/V72TdndXPfRNuXWCFtbnXe6ncdRCHh657wKrcuhpwxMa0KiSQdIE3M
	 G2TEwPMpxQNLycKf2fDeKzF2uQ0QwWUIkiodgFcU5LHhsLOOoloVLUVOwn63N6ZAZUMbH
	 H+Rvk6LXFJ/EveghlJo/Ym3bpgVt2d5kSEFcDI1kYb3sPDXH/x4Vfv+v4oq9mprujiYrJ
	 Ur/ysJ9kiEuEIMI9nIN1i/CdKSWejjGa5ML0Xo5tKWPF/LDqybYVxWxdmLqyrGQcYVkk3
	 od7kmsnQCCfkM513WR5gCwpPOyhWKI/JReHLJoqydOKKS1go+zX9JLbkXEeqGbuBGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlIGff3g;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D35606A32F;
	Thu,  3 Dec 2026 09:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dlIGff3g
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B37582Q1464519;
	Thu, 3 Dec 2026 09:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=KxoOHUJjAmdWxadcmVSEPzaSDhlesq
	M8SA48GS6AaDU=; b=dlIGff3g9TQyiJoBb+tAzL7NMF2bTiN3EH3T7ya6ugZmN1
	Fkob5VqWsgkO766UCHAphpe1PVeKnJrzNAV6mpxD57OZ1ev6ZzRkH5sxjnV4xeMo
	q0RuyJk1CxVX59U4s6XYH+4+KBDlnQV2U3dWLK0bOm7RoB5gBiD6PvwSSZd0GnsA
	0KQe+lj2I0oJxkoTv+pyLV0kcUpPI/6Q1SsjLrLnP+4Y/PF58pHH8cH0eVCUNH4E
	ATTQqASbGP5+moQtjgW2xlBRPBhz8GnHe4a6PFiQV1hjK0GvDQvfdx4YxSZQ+0yd
	0s2lrUw3W/AzWJnOdU/co0OQZT6tFBnG8ZIwc1Gw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxafr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:37:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36nGRW1550832;
	Thu, 3 Dec 2026 09:37:52 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa0peg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:37:52 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B39bmVm29557412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 09:37:48 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 300DC200AE;
	Thu,  3 Dec 2026 09:37:48 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 008F5200AD;
	Thu,  3 Dec 2026 09:37:47 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 09:37:47 +0000 (GMT)
Date: Thu, 3 Dec 2026 10:37:46 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Timo Keller <tkeller@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
Message-ID: <20261203093746.12992-B-seiden@linux.ibm.com>
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
 <20261203-uv-fixes-v1-2-3c605396591e@linux.ibm.com>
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
In-Reply-To: <20261203-uv-fixes-v1-2-3c605396591e@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX7HXBJUYLY3SP
 ztI628n8WLYjul8ppdQOsIQis/mFWiWEdZ8vkMQhYwVb4yeo9EYgJIaZ65wiiEjrN7Cw9zY9/Ez
 NRGZMMCGKkPOQUh9XoWdmoD5PUwPAUNL0lNrh0RhOOfgBDBF1TptwfeJgGItqZvNoxcuRmEKZyl
 Anikm/cSHmrpBlxYlhSmT5qijAZRvEE80txptGuUO0RNYldHEbEvefwJib7x5FoDUiQhFe2U2K3
 8HCEwHLExkMazVwSznJVr9aCdqOjNihqPAZgE5Dt3BA/GFgrJ9Ew/k7LjrFml5p8vVeOFPUCn8r
 YIhY1j66+VXy6OGto/S2UH85n1V7TpZ5+RhrXKRzKrSKnGJUq+eqQaApWGmuvCj50daGR4jHUY0
 cVbxJAQWnxIhDrsZA72ye+pM20m65U7DyOhGaaeiDcHtqxN56n5AGzcStL7R9M7aTJdBHe10YgB
 8vVq+hbFUxZ6RyGulOg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b113870 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ZRYZF7nx_tyu5F20JFcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: XBwnBxVmzM11_RdxqAn4A0GXGUTujYRd
X-Proofpoint-GUID: XBwnBxVmzM11_RdxqAn4A0GXGUTujYRd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXzOgeC3u2uuuS
 2B5Wym/4peQ3qj9CXA/5O+Mv+QpcNlf5ruod4KTd2mQ+RigtQ4hlz3p0r39KQirmFwIPZIzQsVx
 4EhVr+qTEFUEi0/Gq4qjw7My6SEyJ5k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Thu, Dec 03, 2026 at 10:02:43AM +0100, Timo Keller wrote:
> UVIO_SUPP_UDEV_INFO refers to UVIO_IOCTL_UDEV_INFO_NR, which does not
> exist. The enum value is named UVIO_IOCTL_UVDEV_INFO_NR. The macro is
> not used in the kernel, so the typo went unnoticed, but any userspace
> using it fails to compile.
> 
> Use the correct enum value.
> 
> Fixes: ea9d97163523 ("s390/uvdevice: Add info IOCTL")
> Cc: <stable@vger.kernel.org> # 6.5+
> Signed-off-by: Timo Keller <tkeller@linux.ibm.com>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>

