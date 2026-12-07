Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661800;
	b=XNyOS1dRI56ua2LjLo2A9J2zKSM2IFeoEndgmeqHbFkh8gnn6/V2lD0RPgAZ/Iaj7+2N
	 EWw154/SHOxVQuqgjGivZBJE4QxN02+6QsWqQy6vM8IGbX1HZ6illheImW8xxB6s+ajHF
	 IpIs2cc696ggGDyV07+4MvIqmROhYEpCc/fNXU/A8BJoW5mk2cbPm7UV+ga6yCVmmL+76
	 DUz2H5E7GISRsA1LYY6l+ZZ8poEBaU4uWhXW7CHkrko135GpQUyHxP6QbQUNIAtMGkEfG
	 0YwA2aOZHXSyjq+9w6vz9E7YTKjy6A+Bp52H0+6XaChIh/jk1yjPlsacPksKetWNFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Py3rPAihk067L/kU0cZykUxo1f+QRsG/OnkD+T5akRk=;
	b=TsAt8sPvQxccDtIOpHZkSe9QiY4/YF6bGjUjwYX+5G4B9/RP9pjz6o/+WUZ8mPvU/6S4
	 xy4qRwiI01PrhEr50J7dddfBzhqasbVAilYS3zojv3GWhEKexddkEMpOcwYrHnIwlsksT
	 jYaY1Eew6AY567QAcFb6amqAJcI7INFWCPW/MGnqeg8wjs44BI3/LaaDtZFT0pE5V/aZS
	 gAEBr6mivZlSWdxoFYOlejVlzzs3bAPJZxhML2FmNoBY9WW9M0hnoEzaPhkMA0sZsJlrr
	 Q3kFwFk0ZWbvYipZ3O3wow5ERa8p2TpBvlVUm+Iyoi+JjK9npU+Cy/r3Nu7t43+q7XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F7C8iRqs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7503A606A321
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 16:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7503A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F7C8iRqs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2236613f8f.1
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 08:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796661798; x=1797266598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Py3rPAihk067L/kU0cZykUxo1f+QRsG/OnkD+T5akRk=;
        b=F7C8iRqs/quPaJcBo7bgGgiROtrwm3ANVa3ZtOQeaSJw4zy9KpABuWZSGy28VZs6Pb
         ustHS2Rhm8bh62SIpWexjICqQzXhjNozhbJENnv6Z6Ybm9KMqxuFhepLZa0/aWy5gV04
         2mn+1MMD+hQSwWMiRqeSC0JetWiVxo9FELf1sqLzun6rgllZFL6lDCmrkumgTojyFte7
         avALQdOpPleOIVTLA4Mp0OWogkHkXJ0IWqVbAHMyaMZ3oSnwDtv72fWeQdfJnw0NUK7w
         7LV/hE9xswSDj+eC8NXE9dcFuUOTjZQVBHgHUEPCdhn0VS2G4pFQV9YSbNlNdZ+g0nQc
         4E7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661798; x=1797266598;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Py3rPAihk067L/kU0cZykUxo1f+QRsG/OnkD+T5akRk=;
        b=orjUnYOQbwX5OZX/ZPvwO7QXWKnwc/dQkys1HRtSJThEBH9BcPcowUM1/6ywz9YIER
         bDEFNHFNSNBaySX8NGaRkWZkjc4tE8Vvun6O8dbZledrDNoPU/FK3xHaMwFCoWG2Q4vT
         7p56nVv879noh+VUlnePqYFhlNa1KBre4NqwXnxTCK9CL5Fo6qqu2+XLsxb8kCWhI6PZ
         MIygf8IQveuEKQM/GyZGuDyOfoGX6Q2Xa7fS676GpaRiT6HTYQ/nYFn/aj8WZ2KxiLqq
         6AEIjmxwlkbXKnG6qm90Mju0+LysZVHWbCAuV/Ue7o4nwkTsBsqYu51Jxm4qVC+T6irl
         Ruwg==
X-Forwarded-Encrypted: i=1; AL+hErE1IcdFJvUqImRH/O5h3RL36XmDXfN4bOnPwtlkRqQOZ5l3RknD2knNNLIoiK1+3ee+JcC6SlihwC2Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHTU6j/PcWWcRM8n9YLyMQZSbUAj0NNrF8Bav/IjhHibJ2p5bBA
	DTcqipU3ujxcrUqJhhgFaDQT2GJHNLfx/n/dh1/HuoJvfpM+R2NNBKBDLbJlXV8LkZc=
X-Gm-Gg: AZFdTZcCEAm+9qMg1pxUW6ZyMzcBwFO64gN/vW0oCDEUYwJ/34Y2obmHsfRm6WI1dAs
	S2a8gOGp4u7xlnI/Rsex9K1IRJOoTICE7LQjek1bugBFgaXpagHgKXXYcTelEGtIn6BICI42XDP
	XPNDqgFpJfYyhRf/6n/6Na1penilqGSPuhXDm7W0A4muVNMhczEeoMKUMv3HYUKW3ufuNCOD+st
	KRrBqCRY4Z+i0Z1C+77qPro5Y2zFEcGTlXweGjGmyXPVU6MOMMpPz6sIo+lK9Htrx1gPSUjJKwC
	jB7p3mZSmwjYSYgDVIRA3+zrpN7JR+CO2GlSxVIPmSsjzzM0lgGKalDO8oi0Dy53Y3Qg5Eg1l4P
	1jF3iVaq0ErwYslS3darhlsEOZTC5p23rC64OGsod+tRZHyou/cZZQFG4a5pKtIeEjtSeiE6a8u
	/29H1ylQxhQMEYqt6i3qlzOaoF9+SsPRpmrdvtecQtx2XEQ19+Z8r+G8nyTaozM1TMOiW4M6BQ3
	mZxp8EUvTvQRcq1AsNmpxOe6NbrrDgRkS8fJOSaFWuTwdFfG39mR1+FAo8nAgQJLikM/Hxy9YeE
	zqP0243eeo6NF1HoFKvOd4qJNokC1jNepSzAQ+OQ79J1pgKkypctnycFyzZKWGqTN656qhssrDA
	EuD6b92L0lyziBpG0tfYu
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr12611448f8f.28.1796661797854;
        Mon, 07 Dec 2026 08:43:17 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17302b0c9sm24081991f8f.28.2026.12.07.08.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:43:17 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vineeth Vijayan <vneethv@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org
Subject: [PATCH] s390/cio: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 17:43:07 +0100
Message-ID: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2296; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=pcOllxDRI+caZmoRfQ3mbQ5Jbg4qlmmF+CHyjVcF9lA=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFuIbK/BxXhG7yQkQk/7fgfrau62ToqS5KiGRv LdMBh1RKniJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbiGwAKCRCPgPtYfRL+ Tsw+B/4okLQO06eVv6BJq/5tENGYIugdvyiTigW+jkDv5/JfX6URLClcNE91Os9NFYr2g2dGSy0 XIQbpEsg2TGmu8NnCnsOyjI3KYPk3fmMTwElNtbKmzKovWvToQ8UImLZxydEyZUcNx60cOtrooD SuE9bsOWwUU3rKdnjBGJ8PVGVPjyArD3xbiYG79O4skyzbmdeU8wxuYsgUa8fSmZJAd4Q4qRvD5 emtJ3MG7OkeCRA79cFQSN0SdwIrUWnrcacqaxz9QN9aWZQVmS9sF6/RmZDhuW4qRtZ/TtTcTOfE Ws3UycfaAkF/pYVXIe+lSvKkJfC/8IB3JaVjoKKUdsg8yqLV
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

The consumers of drivers/s390/cio/cio.h only use two different
*_device_id structs:

	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" $(git grep -l cio\\.h drivers/s390/cio) =
drivers/s390/cio/cio.h | sort -u
	drivers/s390/cio/chsc_sch.c:css_device_id
	drivers/s390/cio/css.c:css_device_id
	drivers/s390/cio/css.h:css_device_id
	drivers/s390/cio/device.c:ccw_device_id
	drivers/s390/cio/device.c:css_device_id
	drivers/s390/cio/eadm_sch.c:css_device_id

drivers/s390/cio/device.c includes <asm/ccwdev.h> which provdies
ccw_device_id. So including <linux/device-id/css.h> instead of
<linux/mod_devicetable.h> is enough to keep all drivers building.

The change passed an allmodconfig build for ARCH=3Ds390 and brings us one
step closer to the goal of removing <linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
 drivers/s390/cio/cio.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/s390/cio/cio.h b/drivers/s390/cio/cio.h
index 6d28a62bc67a..99d1e2f783f9 100644
--- a/drivers/s390/cio/cio.h
+++ b/drivers/s390/cio/cio.h
@@ -4,7 +4,7 @@
=20
 #include <linux/mutex.h>
 #include <linux/device.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/css.h>
 #include <asm/chpid.h>
 #include <asm/cio.h>
 #include <asm/dma-types.h>

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--=20
2.47.3

