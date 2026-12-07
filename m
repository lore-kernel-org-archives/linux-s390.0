Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647247;
	b=0x5Lgpjs9gLqBvn8WQssqAcqBrqbYZ8buzIB328bm0JkjcTSXQFDlP6A/7UGU+Ji9kJo
	 kkOhAqVYiDxNW04gpqj0nZBaH7zduSHBn5S2Ijv270xCeuNYpbRub1vzhpECAckFEaxih
	 5MDxFvEwrosbbYHv/7JdkvmN4zQHzZr0GEiKKcKLkDuY1OSWuIWwOJefb+/+5ocU/Khzu
	 7q1NnDdSWnXDKjv9jSBG6um1bQb+9R4X0ACKlvpWVPX23mkeSjOYMr5r0Y6LHXX58bbot
	 htc2chcbmSzeISvYbGp+W9/WqCN6F99L0CyQEUMhDdgW+4WRMr3DJl69mQvJy3NsRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H3m271QcgyCMqmQZnVyUbwv+MCyXBd4uMfCqcpy/Img=;
	b=0jkKOus7uC2pGaAVbpVz9xNZGkJx/iWmidTMPHU9h4ThU6o0ToUrXWfIxyAbcCFKcxYK
	 tFMEG8HAfIXN+XGBPtzq+d3c3DBYvhgrGAi7S+ZcJQ/5mM0vyxW9Q6H8uwtfdG1qUA4Fb
	 bW8NmYdcbwJ9pHBm0cNdEzYaYSkxy4VZ+nJYHlaa/ojLnmdylZWv6bKKrCEqJB4btB0OV
	 YAP3JGo15BMtHYoPVJyjuOZK6V4WnGzwhwxBM34WxUTYI+EZCggkK674jSlNdQU64vdgt
	 HOs6M7rHxjQvmU8r6EbxjFOUyeMKtU1BZYFkmU2+pncwT/R6pANriBfm/lAmIJ2vZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qw4tbF8+;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F3E606A31D;
	Mon,  7 Dec 2026 12:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qw4tbF8+
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUJjR1912651;
	Mon, 7 Dec 2026 12:40:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=H3m271
	QcgyCMqmQZnVyUbwv+MCyXBd4uMfCqcpy/Img=; b=qw4tbF8+5poKds49A1GQLn
	Pha/seXE4DbtdRuFSIwXWlAS6ZJHqoKzuM/NPdFe4TqszR6Hv0OfrJX2u8KnPaAN
	pYQ1tOHy4XpNMQqTvcN+PYb3IH0Z8Y7cRIJQ29YAxzhqJkrCS7NNS7lICkkTnuzN
	mT+tmLA2U5EF2UfIOSL/0/iXp3lLUbvaG4gSKzkBKBr2FFjHjMQob4WC2igBMbF2
	SPeZGFKSuzKOZrEUDQidSo8qszCPNE8sGE6sk4HrjqtwLNX5s4XSs7ejtPYIzhkH
	UMdz+zxLs68UW0vEi3bVUwQLSqKpwCoiTk0Sgc7QZv0xh6Un1ds2XhfebvuqG+TA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0hqj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:40:30 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYIFN3471722;
	Mon, 7 Dec 2026 12:40:29 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh50c1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:40:29 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7CeSOL12976726
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 12:40:28 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6235B58050;
	Mon,  7 Dec 2026 12:40:28 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E5D358045;
	Mon,  7 Dec 2026 12:40:23 +0000 (GMT)
Received: from dilbert6 (unknown [9.68.14.168])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 12:40:22 +0000 (GMT)
Date: Mon, 7 Dec 2026 13:37:23 +0100
From: Gerd Bayer <gbayer@linux.ibm.com>
To: Niklas Schnelle <schnelle@linux.ibm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Huacai Chen
 <chenhuacai@kernel.org>,
        Jan Kiszka <jan.kiszka@siemens.com>, Rob Herring
 <robh@kernel.org>,
        Juergen Gross <jgross@suse.com>, Ajay Kaher
 <ajay.kaher@broadcom.com>,
        Alexey Makhalov <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?UTF-8?B?V2lsY3p5?=
 =?UTF-8?B?xYRza2k=?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bibo Mao <maobibo@loongson.cn>,
        linux-s390
 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev,
        Farhan Ali
 <alifm@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tianrui
 Zhao <zhaotianrui@loongson.cn>,
        Gerald Schaefer
 <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily
 Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger
 <borntraeger@linux.ibm.com>,
        linux-pci@vger.kernel.org, virtualization@lists.linux.dev,
        x86@kernel.org
Subject: Re: [PATCH v6 1/4] jailhouse: Fix leak of device node in
 jailhouse_paravirt() on non-x86
Message-ID: <20261207133621.55611453@dilbert6>
In-Reply-To: <20261204-ari_no_bus_dev-v6-1-855e75237600@linux.ibm.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
	<20261204-ari_no_bus_dev-v6-1-855e75237600@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16a93e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=tT89IBzrPtWtawqT7kAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: CFNdJz5F7vWYu-0e7uiJ4sXYT1OeXS3v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfXwPfbIQSKHqJ1
 eX1HQrJpscFuxz4AKDocATYRUacBPhuZh1kmUKJabKavFxBjyncoMVtAo62/b22sDjHdyUXH1/5
 qyxcGEDC7sFwA//u47Bl1Sg8LfQNnacWB7Lf6K64nv0mvQt3tJDlOCy4pwEkIiRr4q6IK/jG2Bd
 yXRr6Pyx4guVOi5Y/L9WoMxtVdPNEkYy0g8L3CHGYMNV6g+eYZcAPsp4F3+6ZS6yQu579zYqPUR
 qjnI86K+hrJ3gh4inWpBGplWZ1W/zpMbDUiKyRx2CjNpI1evqJfECYQYPITNga7gRGmA166XD5A
 C1hsSGkz8QVnCEm7hXroLEqQCsoQrA6Kwu3ai0XJDJTd88mndWo0O5MYOkfPck3yolqFohRlHv5
 A33aI/lGTjbbXsKlQ78vpInsx/7JLYuu3ghp37o2XnQ8t71O/j99XXhW3A0/k3ThDsuQuwGFd4r
 s8cl05h3YmdqWA3dMbA==
X-Proofpoint-ORIG-GUID: SaH8g3bCtkIJYFjrGCFadE_PTVvhOXhS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX6eKbDMeviNPs
 4DgjpO1xETN+YxIZDPulqGcXcFFoX+RIoUu0JlRK9G2BocsBxWn9RNqI1tLner2C4TYkhSaF0lO
 nQlwc0IvP24okpEca3npTO6lYiu5T6Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1011 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070039

On Fri, 04 Dec 2026 15:14:02 +0100, Niklas Schnelle wrote:
> The device node returned by of_find_compatible_node() is reference
> counted, so drop the reference after lookup.
> 
> Cc: stable@vger.kernel.org
> Fixes: 63338a38db95 ("jailhouse: Provide detection for non-x86 systems")
> Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
> ---
>  include/linux/hypervisor.h | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/hypervisor.h b/include/linux/hypervisor.h
> index be5417303ecf..ce5a173bdefb 100644
> --- a/include/linux/hypervisor.h
> +++ b/include/linux/hypervisor.h
> @@ -27,7 +27,9 @@ static inline void hypervisor_pin_vcpu(int cpu)
>  
>  static inline bool jailhouse_paravirt(void)
>  {
> -	return of_find_compatible_node(NULL, NULL, "jailhouse,cell");
> +	struct device_node *np __free(device_node) =

Hi Niklas,

I had to familiarize myself with the __free(device_node) concept.
Apparently, this expands to calling of_node_put() when np moves out of
scope, as intended.

> +		of_find_compatible_node(NULL, NULL, "jailhouse,cell");
> +	return np;
>  }
>  
>  #endif /* !CONFIG_X86 */
> 

With that feel free to accept my
Reviewed-by: Gerd Bayer <gbayer@linux.ibm.com>

BTW, it struck me that there's a typo in the header guard of
include/linux/hypervisor.h since this file's introduction with commit
47ae4b05d0fa ("virt, sched: Add generic vCPU pinning support"). But
it's probably not the right time to go after these types of issues.

