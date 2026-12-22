Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936796;
	b=UH/6HojRTutkaLJM6Hf+PWZRPrTxufHiYLZyUxamTJUM3vaVPlZUZzQOmmcedudg4PrX
	 K018Ge2dS4sfNPqEdpU5xoYhWoRWFUymqmEDPUDMaQ1K3XrvbVEslu5qdMdqnbwfXwF8J
	 ezLAOQqf1meSG7UREnge4M9wY0dhe/dn6EndHtzPpPvUsz3KqFTHUt5A/to9N6j+nzxc5
	 ExzZQWpqQny+48X/QhtDNu25aOWtEjq+EQA4+PmArBaXrR2UxdrryLQbhiq+LK+3YSjul
	 lZuI2w+x4dp/+ngU5GhVyBMwC/Vm1DxRFxKiIDO7RNxZQxDnSdX3oliBxOh3dNScCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ynh/PtL1rp93+2uc+zuUJd84efjiDDmBn5KaXS96mWM=;
	b=jj2bI/4skiEg+jaqh+AkskIFgRYS/2Rlo8C4SzEoeYTJVu44Y919KJnZKiQKlHJ5SOib
	 MLRqX/cBiBxJO/WS2NGfSZ5E5szhYp2/3Ul1z3QDLATBvdL65Gr/zzXJjFG1e9sQLrCzG
	 RiFuCkwOVeB398A3Xuc1AEwYI0FtsDaI1vq87kOjixPuddlP5EdbxpPuClPqiCkLrq6Xf
	 W4JKoMart+Thr/ZWdr6wj7kQFFwwI7zl08ioZLFJeU6DyTedLdwMLGRMMr0tAmG7q685K
	 Y+o9rnoE2DvSDB5klzQGOanL8P3Y3ZH5/QCP9onmYxdI+ZuDmSG7gwKy4ZoT/yT42pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sJkSVkgj;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19439606A31A;
	Tue, 22 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19439606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sJkSVkgj
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ULtp2661850;
	Tue, 22 Dec 2026 10:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ynh/Pt
	L1rp93+2uc+zuUJd84efjiDDmBn5KaXS96mWM=; b=sJkSVkgjdVGjn4TnTSfgev
	BZ5rcgsLGDBgMsX+KlUCSE9RBoKMHmjhYxIUTkvjMNNBQeYlEm831/tjVAzTSjk/
	JMvH2zZdqMzU1QI9aT8Wy5bbICp+yoNjrZpO09YmJhOdmX+5UXC8ahU0PiB/2r+c
	WJfRNJziVYx6z/5seM54yadOtK3aHQbGYEpvwNgF0swVpP7prdKeH2EHVM+RKoyS
	lWYju2qYRRxdqdegmDsT+4JeZWjHrnjx5Tm8p2ukF4gQpbpFozB6F1h8KV3oqNX3
	DzG0Fg5f08kIh/ve4PJwxaBKP2Hqo9ZSfykGfCzpFmMxZ0NHUXdi5ofsmGZqovWg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm5n43-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:53:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9JODB2052145;
	Tue, 22 Dec 2026 10:53:13 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58k0cym-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:53:13 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMArBZZ20841148
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 10:53:11 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5449858050;
	Tue, 22 Dec 2026 10:53:11 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E32B58056;
	Tue, 22 Dec 2026 10:53:09 +0000 (GMT)
Received: from [9.111.54.181] (unknown [9.111.54.181])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 10:53:09 +0000 (GMT)
Message-ID: <8134c4dd8e393298b80e8b1a198a8b7bb05d8585.camel@linux.ibm.com>
Subject: Re: [PATCH v1 2/4] s390/pci: Set PCI device state to normal on hot
 reset
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Farhan Ali <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com,
        stable@vger.kernel.org
In-Reply-To: <20261221175948.925-3-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
	 <20261221175948.925-3-alifm@linux.ibm.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 11:52:07 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX1d92+/vfdyYL
 x3AkB6LvwFJ/jqBTyzRIU0Tx62gHpIcJyax22f3WfxTULeGOM18QKXi7wDSY8wl5Afxuj+wk7ER
 1xrPYmt0Lg4z/hGWdIN9AfKxeyxKV2bDA+yljs8ENEmXjSZjeyVz8yoiOqzOP6Wy3CVIyDPW6lq
 6vdM10gW9G9uGoSs9ROIU7+FZ05+OoB+n0R8SXDpaey70pWlK5v3DXLIWQcvUNi8gQnPAbc7AhK
 jLgJ0/ceeZxh0QOFVi9zm9/LrUt4i3OEMvC2F7rs9AUvhyAn1OODXHxSyyaG7tvl3A3R+oQ7epC
 06pWapIVzYDHm4yGL0NmoiVUIJgSo6iFIUDp2X6dm4lb7nB8dZzBJNHIDH4KvugUdixK5wbIQrU
 KCkiQ7fGRTCxEmGnol+YmqyJQT5btvH00Mv063yMt40e3oC8EhR30rX6iZ9GjAHMmW/IP6GPXuD
 M3xK6C0r+EtLpX3zWEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX/XCrYOGjkkNP
 rfBaHaCFLfTvBbT7TzCHQlHO8zgeHLyiYKEtspfin4Qb8tMhJYGrsRHCgP8ZnL35+YhlT4O/uhL
 HhDlLFDrLxQpT65kJPGwry6bzEoh6Nw=
X-Proofpoint-GUID: J_KRQX-m4ldfrg-DgryVD32oqiYe43Mj
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a569a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ZASPwxH2FwHlzYcXuNQA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: J_KRQX-m4ldfrg-DgryVD32oqiYe43Mj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220025

On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
> After a successful hot reset the zPCI function is back in a normal
> state, but the pdev's error_state was only reset by some callers.
> Do it in zpci_hot_reset_device() so every caller gets the same result,
> and drop the now redundant assignment in zpci_event_do_reset().
>=20
> Fixes: 9f240376d034 ("s390/pci: Store PCI error information for passthrou=
gh devices")
> Cc: stable@vger.kernel.org
> Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
> ---
>  arch/s390/pci/pci.c       | 7 +++++++
>  arch/s390/pci/pci_event.c | 1 -
>  2 files changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> index eef10dd1beed..283eac13740b 100644
> --- a/arch/s390/pci/pci.c
> +++ b/arch/s390/pci/pci.c
> @@ -785,6 +785,7 @@ EXPORT_SYMBOL_GPL(zpci_disable_device);
>   */
>  int zpci_hot_reset_device(struct zpci_dev *zdev)
>  {
> +	struct pci_dev *pdev;
>  	int rc;
> =20
>  	lockdep_assert_held(&zdev->state_lock);
> @@ -804,6 +805,12 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
>  	}
> =20
>  	rc =3D zpci_reenable_device(zdev);
> +	if (!rc) {
> +		pdev =3D pci_get_slot(zdev->zbus->bus, zdev->devfn);
> +		if (pdev)
> +			pdev->error_state =3D pci_channel_io_normal;
> +		pci_dev_put(pdev);
> +	}

Sashiko says:
"Unlike zpci_event_do_reset(), zpci_hot_reset_device() is also called
from reset_slot() via pci_reset_function() or vfio_pci_ioctl_reset()
without checking pdev->error_state.  In pci_dev_set_io_state(),
permanent failure is terminal and only pci_channel_io_frozen may return
to normal.
On a permanently failed device, pci_dev_save_and_disable() skips
pci_save_state() while pci_dev_is_disconnected() is true.  Clearing
error_state here causes pci_restore_state() to write unsaved config
space to the device and revives it for future error recovery.
Using cmpxchg(&pdev->error_state, pci_channel_io_frozen,
pci_channel_io_normal) would preserve pci_channel_io_perm_failure."

I think it's correct in that we should not allow this to get us out of
pci_channel_io_perm_failure, but I think the better solution vs the
cmpxchg() would be to not attempt the reset / zpci_reenable_device() if
pci_dev_is_disconnected() is true. This probably deserves an info
message too.

> =20
>  	return rc;
>  }
> diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
> index d6af4015223e..44c4daa71fbb 100644
> --- a/arch/s390/pci/pci_event.c
> +++ b/arch/s390/pci/pci_event.c
> @@ -185,7 +185,6 @@ static pci_ers_result_t zpci_event_do_reset(struct pc=
i_dev *pdev,
>  		pr_err("%s: The reset request failed\n", pci_name(pdev));
>  		return ers_res;
>  	}
> -	pdev->error_state =3D pci_channel_io_normal;
> =20
>  	if (driver->err_handler->slot_reset)
>  		ers_res =3D driver->err_handler->slot_reset(pdev);
