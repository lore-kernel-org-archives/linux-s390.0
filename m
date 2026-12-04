Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381272;
	b=qOz3n7fnaGKzAzUNBxMdY8aC64WwiL02MXhwKtGjfTopBIX7p06HfM/uMPIWqcJxtrA2
	 O9xDzOoYvhGqOD/Hh19qWg9MiefQlTmlabGzHLrdVXRuUVY//M8p0wT7gTX3zrp3lKKIS
	 DyAWfkjOmPcGrCI8RGzJNex+ErRvjLVVhKkSOSQomHsZ5ctbAnZabDb6FaFbs9TgwoYHR
	 LtgWwrZrGTZDMlu0ssnUHNzAknfNbbEr1O3oc7QcbiMgBPMIRGuWMd+dvpvzW9Ae8C7bn
	 frXd169RZGtS8Pj2Lo2+07okcnoYq5f95I1jt/2tX5f7XfFHWjV5gsGtwLtuHMbqO/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=qchowmzWSPekYXG2JQMKSDmzr7evSo2cDb0W1spiSPg=;
	b=KnXbto2Xt2eWzPBXIX9GbH4Y/km2PV3l0BhMqyRyjJhVtoFxHLJVTlj+c1Yvb5AIYbZU
	 fBmOifvBAABgDAghnqVXfKh594UsgtuKUCJ3wEicpxfQajcekMr7KeC0mNPj58yEoXxtb
	 Mjjd62ybdvsV7MZAhjR9cdllOETJUlKEvwgfQSZ8X0MEtLx9K64AMtvoTh7ZElw0b7Rnh
	 J0rGkhYlEXTKjv72HcnWWl4MhP/jZemrLc0M4UvmnKItVuKYYIkUFyV1XF6UaK+TF4GAP
	 A3GNVb3e+QUeZ5K5XkyXE2etx0LMzyRLmHhE1DR79ckbjgswnpQ464sWYHUywiSkpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGeWTBTf;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66F606A32C
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 10:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE66F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JGeWTBTf
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso7414795e9.3
        for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 02:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381270; x=1796986070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchowmzWSPekYXG2JQMKSDmzr7evSo2cDb0W1spiSPg=;
        b=JGeWTBTfu3LFOEvNJzVqs+cF30lzlt8D6O4uBJ/HAaK/Tu9QPpi9C/7Q3Iymz/rZ+g
         g/ywmGlP+5dNjRQN8D0qlF+3kk9oQ89mmOcQBBYk+bycj7LBu/49e15XXPswuOg0Q7kU
         xDZMJsVQOcaTV/dSfkUKzSEZVdq9id82wV14PFB7Yv00QxPHCD+sK6pWJGUdB0thD9AU
         Rd4+7seEN7ab95qbr4MgFZ0n9/Pgk+wI2lK2sDGvNdroPPwy6TE8Rhi0EYptC0qt0i40
         eGqxwSlmsOnz99tKhoel7cHw6ZV4d4+p6Q6AMdPXQ4AaJIWZWj8W04m3nWrB12xibDIP
         Wh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381270; x=1796986070;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qchowmzWSPekYXG2JQMKSDmzr7evSo2cDb0W1spiSPg=;
        b=rkwDL9JMO63zucPbCw27Nj9tAhjOl8bopRcGjX4Ihk7ducra6hrpWqeO4Y9GAQAuHF
         BPSZ3Xh8D1xcaghXMCaAacQJoFtyCwOT0BM1d1eGtHz8/eEw4uWXAOVAIGz6jZIpXbFb
         NdehiSSJT4GdUNNUTdu4Cuwfwv7TwnVHw/kkcLQewtwND1XQgNN6C02Zm9loTFafS/eZ
         ldDVl5S3dWbv1nuexoWQlC1yVtqC9HONjqZrkNdYpTz7L5K4BOQcs6vlvuwoAUkiu/Eb
         svzapMtS/fe8sOQ6zaUDG3ApwmsD7JT7wrxEps+xI/XUFBpDJEcVzJ9nVtTyXhjatLAq
         SMaw==
X-Forwarded-Encrypted: i=1; AL+hErH6SUyH70pNfxrhLN+2m7UY4ltFJbuFdul8wmjEQfwcPcSI2lGQw+GNf9iyT6eh0Rc3i0enTmDv+Ma4@vger.kernel.org
X-Gm-Message-State: APuU4Z8hyL0Um/Lr7nRj/MFQ2pTCdcf7QpvxsJaJ845L29S4Wbmuh7+D
	K8BSOWd5Gr+pCLPXEAnSff3KF3Lwz39bHJhz/cMDVApzVW+kwl4FPAtpdkiDmbd5X5o=
X-Gm-Gg: AZFdTZfoPwH4T8FaPbe9U85z2q2ar2OaWYjNCGO1BzfUQGTnINo+v9Bh64Z1C1KqGXR
	i7MAKF9Kt/6NKOfJDte4mnFHS9iwiXfEWFLFFk0QRZfO6TTBxGmC6dmL1okh0zpz2oZHL32gpQM
	J+0uJDnBp7hU+j/NzFYq+ON7zOaSxqVRwexU+kn+g+ebvm7rO287MpojstskeL+9pk1NMKTpdcm
	BSNVXwQ0d+tfuG62v9CETwH6R0hk3jh609qG/L6+lK5fKzJ/VWffbxoHeJsznfFxG/A7SzsQHb3
	rKrGhTM3+nZcY+6L+42VtFijABjBXh8Vxk40Z3RAY5y2kCjaRDQpzrMl4x5TbQeLQeImiSMoIkG
	hCqRQU61tOLUURJPXHZqzRFnqKu8/avZm38K06gXyhkqQgr97qzILpPf0w4PD4dLCcJ5EAsX51f
	mOGmLgbmf8TTiHXtr6peUrywb0YMAUvyF6Tjf9eFK4670s/ItQgc7e84czUwDuITt+7qQ+JQyQb
	F3J6sURoBSGM+iW1XECtJMp5lUic2CJ5ptUpMi9cm1u5Ch15khtQjcvbNj+0sNttWGxzUDXdWbP
	n4qc0MqfoOV+uUWQemOn7OMjvE2B2Q1lzXVBdOY0eHsttuYGQphsWvG7WXhm1eThV9qnv9w4EzQ
	dMg7fIBtL1B/8lblV
X-Received: by 2002:a05:600c:3543:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bbeb8bd0cdmr29810665e9.27.1796381270223;
        Fri, 04 Dec 2026 02:47:50 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe0030c6fsm161027025e9.2.2026.12.04.02.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:49 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Alex Williamson <alex@shazbot.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Gary Guo <gary@garyguo.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Michael Kelley <mhklinux@outlook.com>,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	Eric Farman <farman@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Halil Pasic <pasic@linux.ibm.com>,
	Vineeth Vijayan <vneethv@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tony Krowiak <akrowiak@linux.ibm.com>,
	Jason Herne <jjherne@linux.ibm.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-pci@vger.kernel.org,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Longfang Liu <liulongfang@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Julian Ruess <julianr@linux.ibm.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	=?utf-8?q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>,
	Eric Auger <eric.auger@redhat.com>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Simon Song <xinmengs@nvidia.com>,
	qat-linux@intel.com,
	virtualization@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	linux-hyperv@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Subject: [PATCH v3 00/11] driver core: Disable driver overriding by default
Date: Fri,  4 Dec 2026 11:47:18 +0100
Message-ID: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5845; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=mSUwsHvk2u1tJS27kNQtvYwzwwFTooCcu/2NkCLXvhQ=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEpo2vSulTT6uvAyyLtkTkoZyYdpGbpSoZg3Zp wRrnaWuVI6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaNgAKCRCPgPtYfRL+ TidDCAChxb8s0BfLmRTSfuKAJO1OErZKC0AVjWY1mcE1PjVnPiuHTNP+Y7QU+lTiPwLZd68L7vD 1gVNO92UM2lBe5O7eAV+cZAr9YutFTC8r0HBeo+4n5R2E9vXIktNeziPpA/XoRmkpBmp3rUC9vV 7WJBb6j4g2Z0HEsvYi/mMkSbRMC0LolDZC97ubEcWo15im/KreqnPOy6bAh1KBEbXDDpdK8abjU 1RSBs2RZoNJ5qlGVwxCd4gJG05Ur9f2XdFwXr57x4ipisiadGE7zOwMvsWxnZ6gDv+rSnFrgL8y uGMrUEoz2x2+gsBV44wNT0WlgwTSDtriOC4HwGyVg3GqFBmn
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

here comes v3 of this series, compared to v2[1] the following things
changed:

 - reshuffled the series to have patches which I consider adequately
   acked by maintainers to be picked up (that is patch #2 (spi) for
   sure, I'd say #3-#5 (remoteproc, s390/*) are fine, too).

 - Added a patch by Peter Oberparleiter that was created in reply to
   v2's patch #4

 - Dropped a =1 in patch #1's commit log that I failed to adapt for the
   changed parameter usage, thanks to Michael Kelley.

As before this series closes the possibility for root-triggered oopses
which happen for many drivers when bound to devices they don't match to
without the driver_override mechanism. With this series drivers must
explicitly allow matching devices using driver_override. If a driver is
missed, this can be easily addressed by setting the new driver flag (as
done in patches #2 and later) and for end-users there is a kernel
parameter that can be set without source changes to restore the current
behaviour (with a taint however).

Danilo Krummrich wrote that he expects a stable branch won't be needed
and just taking the whole patch set via driver-core should be fine. I'd
give him the responsibility to judge if the patches without maintainer
feedback should be picked, too. If you're such a maintainer, an ack
would be helpful for sure. That would be:

- patch #6: PCI: Allow untainted driver_override for PCI stub drivers
  Bjorn Helgaas <bhelgaas@google.com>

- patch #7: vfio: Allow untainted use of driver_override
  Alex Williamson <alex@shazbot.org> (I assume that one is fine, too,
  given he is the author of the patch)

- patch #8: uio: Allow untainted use of driver_override
  Greg Kroah-Hartman <gregkh@linuxfoundation.org>

- patch #9: clk: imx: scu: Allow untainted use of driver_override
  Stephen Boyd <sboyd@kernel.org>
  Brian Masney <bmasney+clk@redhat.com>
  Jerome Brunet <jbrunet+clk@baylibre.com>

- patch #10: slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
  Srinivas Kandagatla <srini@kernel.org>

- patch #11: ASoC: samsung: i2s: Allow untainted use of driver_override
  Liam Girdwood <lgirdwood@gmail.com>
  Mark Brown <broonie@kernel.org>
  Jaroslav Kysela <perex@perex.cz> (?)
  Takashi Iwai <tiwai@suse.com> (?)
  
Gary Guo mentioned an alternative for some busses in
https://lore.kernel.org/lkml/DN4RPY231N71.1XDIB9HKGBU0O@garyguo.net . I
didn't check/understood his proposal in detail, but I think for all the
busses that don't have their own override management the approach from
this patch set is the way to go. For the busses mentioned by Gary (CDX,
PCI, s390/css, s390/ap, spi, and vdpa) the special handling can be
discussed separately. 
@Gary: Please speak up if I misjudged that and this series needs
adaption.

Best regards
Uwe

[1] https:/lore.kernel.org/lkml/cover.1795171088.git.u.kleine-koenig@baylibre.com


Alex Williamson (3):
  s390/vfio: Allow untainted use of driver_override
  PCI: Allow untainted driver_override for PCI stub drivers
  vfio: Allow untainted use of driver_override

Peter Oberparleiter (1):
  s390/cio: Allow untainted use of driver_override

Uwe Kleine-König (7):
  driver core: Disable driver overriding by default
  spi: spidev: Allow untainted use of driver_override
  remoteproc: Allow untainted use of driver_override
  uio: Allow untainted use of driver_override
  clk: imx: scu: Allow untainted use of driver_override
  slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
  ASoC: samsung: i2s: Allow untainted use of driver_override

 .../admin-guide/kernel-parameters.txt         |  6 +++
 Documentation/admin-guide/tainted-kernels.rst | 54 ++++++++++---------
 drivers/base/bus.c                            | 51 ++++++++++++++++++
 drivers/clk/imx/clk-scu.c                     |  1 +
 drivers/pci/pci-pf-stub.c                     |  1 +
 drivers/pci/pci-stub.c                        |  1 +
 drivers/rpmsg/rpmsg_ctrl.c                    |  1 +
 drivers/rpmsg/rpmsg_ns.c                      |  5 +-
 drivers/s390/cio/device.c                     |  1 +
 drivers/s390/cio/vfio_ccw_drv.c               |  1 +
 drivers/s390/crypto/vfio_ap_drv.c             |  1 +
 drivers/slimbus/qcom-ngd-ctrl.c               |  1 +
 drivers/spi/spidev.c                          |  1 +
 drivers/uio/uio_dmem_genirq.c                 |  1 +
 drivers/uio/uio_hv_generic.c                  |  1 +
 drivers/uio/uio_pci_generic.c                 |  1 +
 drivers/uio/uio_pdrv_genirq.c                 |  1 +
 drivers/vfio/cdx/main.c                       |  1 +
 drivers/vfio/fsl-mc/vfio_fsl_mc.c             |  1 +
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    |  3 +-
 drivers/vfio/pci/ism/main.c                   |  3 +-
 drivers/vfio/pci/mlx5/main.c                  |  3 +-
 drivers/vfio/pci/nvgrace-gpu/main.c           |  3 +-
 drivers/vfio/pci/pds/pci_drv.c                |  3 +-
 drivers/vfio/pci/qat/main.c                   |  3 +-
 drivers/vfio/pci/vfio_pci.c                   |  3 +-
 drivers/vfio/pci/virtio/main.c                |  3 +-
 drivers/vfio/pci/xe/main.c                    |  3 +-
 drivers/vfio/platform/vfio_amba.c             |  1 +
 drivers/vfio/platform/vfio_platform.c         |  1 +
 include/linux/device.h                        | 19 +------
 include/linux/device/driver.h                 |  2 +
 include/linux/panic.h                         |  3 +-
 include/trace/events/module.h                 |  3 +-
 kernel/panic.c                                |  3 +-
 sound/soc/samsung/i2s.c                       |  1 +
 tools/debugging/kernel-chktaint               |  9 ++++
 37 files changed, 145 insertions(+), 55 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.47.3
